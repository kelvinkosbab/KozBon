//
//  DiscoveryHistoryStoreTests.swift
//  BonjourStorage
//
//  Copyright © 2016-present Kozinga. All rights reserved.
//

import Foundation
import Testing
import SwiftData
@testable import BonjourStorage

// MARK: - DiscoveryHistoryStoreTests

@Suite("DiscoveryHistoryStore")
@MainActor
struct DiscoveryHistoryStoreTests {

    // MARK: - Helpers

    private let launch = Date(timeIntervalSince1970: 1_700_000_000)
    private let identity = "Printer|_ipp._tcp.|local."

    private func makeContainer() throws -> ModelContainer {
        try ModelContainer(
            for: DiscoveredServiceRecord.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
    }

    private func record(_ store: DiscoveryHistoryStore, at date: Date, name: String = "Printer") {
        store.recordSighting(
            identity: identity,
            serviceName: name,
            serviceType: "_ipp._tcp.",
            domain: "local.",
            at: date
        )
    }

    // MARK: - Recording

    @Test("An unknown service has no history")
    func unknownServiceHasNoHistory() throws {
        let store = DiscoveryHistoryStore(container: try makeContainer(), now: launch)
        #expect(store.firstSeen(identity: identity) == nil)
        #expect(store.lastSeen(identity: identity) == nil)
        #expect(store.lastSeenBeforeThisSession(identity: identity) == nil)
    }

    @Test("A first sighting sets both first- and last-seen")
    func firstSightingSetsBothDates() throws {
        let store = DiscoveryHistoryStore(container: try makeContainer(), now: launch)
        let seen = launch.addingTimeInterval(5)
        record(store, at: seen)
        #expect(store.firstSeen(identity: identity) == seen)
        #expect(store.lastSeen(identity: identity) == seen)
        #expect(store.lastSeenBeforeThisSession(identity: identity) == nil)
    }

    @Test("Later sightings move last-seen forward and keep first-seen")
    func laterSightingsMoveLastSeen() throws {
        let store = DiscoveryHistoryStore(container: try makeContainer(), now: launch)
        let first = launch.addingTimeInterval(5)
        let later = launch.addingTimeInterval(60)
        record(store, at: first)
        record(store, at: later)
        // An out-of-order report never moves last-seen backward.
        record(store, at: first)
        #expect(store.firstSeen(identity: identity) == first)
        #expect(store.lastSeen(identity: identity) == later)
    }

    @Test("Repeat sightings keep a single row")
    func repeatSightingsKeepOneRow() throws {
        let container = try makeContainer()
        let store = DiscoveryHistoryStore(container: container, now: launch)
        record(store, at: launch)
        record(store, at: launch.addingTimeInterval(1), name: "Renamed Printer")
        let rows = try container.mainContext.fetch(FetchDescriptor<DiscoveredServiceRecord>())
        #expect(rows.count == 1)
        #expect(rows.first?.serviceName == "Renamed Printer")
    }

    // MARK: - Across Launches

    @Test("A new launch reports the previous launch's last sighting")
    func newLaunchReportsPreviousSighting() throws {
        let container = try makeContainer()
        let firstLaunch = DiscoveryHistoryStore(container: container, now: launch)
        let earlierSighting = launch.addingTimeInterval(30)
        record(firstLaunch, at: earlierSighting)

        let nextLaunchStart = launch.addingTimeInterval(86_400)
        let nextLaunch = DiscoveryHistoryStore(container: container, now: nextLaunchStart)
        // Before this launch sees it, the stored date is from before.
        #expect(nextLaunch.lastSeenBeforeThisSession(identity: identity) == earlierSighting)

        let now = nextLaunchStart.addingTimeInterval(10)
        record(nextLaunch, at: now)
        // After it does, the earlier date is still what's reported,
        // while last-seen moves to now.
        #expect(nextLaunch.lastSeenBeforeThisSession(identity: identity) == earlierSighting)
        #expect(nextLaunch.lastSeen(identity: identity) == now)
        #expect(nextLaunch.firstSeen(identity: identity) == earlierSighting)
    }

    // MARK: - Pruning

    @Test("Services not seen within the retention window are dropped at launch")
    func staleRecordsArePruned() throws {
        let container = try makeContainer()
        let firstLaunch = DiscoveryHistoryStore(container: container, now: launch)
        record(firstLaunch, at: launch)

        let muchLater = launch.addingTimeInterval(DiscoveryHistoryStore.retention + 60)
        let laterLaunch = DiscoveryHistoryStore(container: container, now: muchLater)
        #expect(laterLaunch.firstSeen(identity: identity) == nil)
    }

    @Test("A store without a container records nothing and doesn't crash")
    func nilContainerRecordsNothing() {
        let store = DiscoveryHistoryStore(container: nil, now: launch)
        record(store, at: launch)
        #expect(store.firstSeen(identity: identity) == nil)
    }
}
