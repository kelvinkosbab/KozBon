//
//  DiscoveryHistoryStore.swift
//  BonjourStorage
//
//  Copyright © 2016-present Kozinga. All rights reserved.
//

import Foundation
import BonjourCore
import SwiftData

// MARK: - DiscoveryHistoryStore

/// Remembers every Bonjour service the app has seen, across launches.
///
/// Discover still lists only what the current scan finds; this store
/// sits beside it so the detail screen can say when a service was
/// first seen and when it was last seen before this launch.
///
/// Backed by its own SwiftData store file (`DiscoveryHistory.store`)
/// rather than the preferences container, so it can grow, be pruned,
/// or be wiped without touching the user's settings. Local only: no
/// CloudKit, and records older than ``retention`` are dropped at init
/// so the file can't grow without bound.
@MainActor
@Observable
public final class DiscoveryHistoryStore {

    // MARK: - Constants

    /// How long a service that hasn't been seen is remembered.
    public static let retention: TimeInterval = 365 * 24 * 60 * 60

    // MARK: - Storage

    /// Retained to keep the `ModelContext` alive for the store's lifetime.
    private let container: ModelContainer?
    private let context: ModelContext?
    private let logger: Loggable = Logger(category: "DiscoveryHistoryStore")

    /// When this store was created, which is when the app launched.
    /// Sightings before it belong to an earlier launch.
    public let sessionStart: Date

    /// Each service's `lastSeenAt` as it stood before this launch
    /// first saw it, captured before the sighting overwrites it.
    private var lastSeenBeforeSession: [String: Date] = [:]

    /// Bumped on every recorded sighting, so views reading the
    /// history re-render when it changes.
    private var revision = 0

    // MARK: - Init

    /// Creates a store backed by `DiscoveryHistory.store` on disk.
    ///
    /// Falls back to an in-memory container if the on-disk store
    /// can't be opened, and to recording nothing if that fails too.
    public convenience init(now: Date = .now) {
        let logger = Logger(category: "DiscoveryHistoryStore")
        let schema = Schema([DiscoveredServiceRecord.self])
        var resolved: ModelContainer?
        do {
            resolved = try ModelContainer(
                for: schema,
                configurations: ModelConfiguration("DiscoveryHistory", schema: schema)
            )
        } catch {
            logger.error("Failed to open the discovery history store: \(error.localizedDescription). Using memory only.")
            resolved = try? ModelContainer(
                for: schema,
                configurations: ModelConfiguration("DiscoveryHistory", schema: schema, isStoredInMemoryOnly: true)
            )
        }
        self.init(container: resolved, now: now)
    }

    /// Creates a store with a custom container (useful for testing).
    ///
    /// - Parameters:
    ///   - container: The container holding ``DiscoveredServiceRecord``
    ///     rows. `nil` records nothing.
    ///   - now: When this launch started.
    public init(container: ModelContainer?, now: Date = .now) {
        self.container = container
        self.context = container?.mainContext
        self.sessionStart = now
        prune(before: now.addingTimeInterval(-Self.retention))
    }

    /// Creates a store that keeps everything in memory (useful for
    /// tests and previews).
    public static func inMemory(now: Date = .now) -> DiscoveryHistoryStore {
        let schema = Schema([DiscoveredServiceRecord.self])
        let container = try? ModelContainer(
            for: schema,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
        return DiscoveryHistoryStore(container: container, now: now)
    }

    // MARK: - Recording

    /// Records that a scan saw a service at `date`.
    ///
    /// Creates the row on a first sighting; otherwise moves
    /// `lastSeenAt` forward (never back) and keeps `firstSeenAt`. The
    /// first sighting in this launch also remembers the row's previous
    /// `lastSeenAt` for ``lastSeenBeforeThisSession(identity:)``.
    public func recordSighting(
        identity: String,
        serviceName: String,
        serviceType: String,
        domain: String,
        at date: Date
    ) {
        guard let context else { return }
        if let record = fetchRecord(identity: identity, in: context) {
            if lastSeenBeforeSession[identity] == nil, record.lastSeenAt < sessionStart {
                lastSeenBeforeSession[identity] = record.lastSeenAt
            }
            record.firstSeenAt = min(record.firstSeenAt, date)
            record.lastSeenAt = max(record.lastSeenAt, date)
            record.serviceName = serviceName
        } else {
            context.insert(
                DiscoveredServiceRecord(
                    identity: identity,
                    serviceName: serviceName,
                    serviceType: serviceType,
                    domain: domain,
                    seenAt: date
                )
            )
        }
        save()
        revision += 1
    }

    // MARK: - Reading

    /// The first time any launch saw the service, or `nil` if it has
    /// never been recorded.
    public func firstSeen(identity: String) -> Date? {
        _ = revision
        guard let context else { return nil }
        return fetchRecord(identity: identity, in: context)?.firstSeenAt
    }

    /// The most recent time any launch saw the service, this one
    /// included, or `nil` if it has never been recorded.
    public func lastSeen(identity: String) -> Date? {
        _ = revision
        guard let context else { return nil }
        return fetchRecord(identity: identity, in: context)?.lastSeenAt
    }

    /// When an earlier launch last saw the service, or `nil` if this
    /// launch is the first to see it.
    public func lastSeenBeforeThisSession(identity: String) -> Date? {
        if let captured = lastSeenBeforeSession[identity] {
            return captured
        }
        // Not yet seen this launch: whatever is stored is from before.
        guard let lastSeen = lastSeen(identity: identity), lastSeen < sessionStart else { return nil }
        return lastSeen
    }

    // MARK: - Private

    private func fetchRecord(identity: String, in context: ModelContext) -> DiscoveredServiceRecord? {
        var descriptor = FetchDescriptor<DiscoveredServiceRecord>(
            predicate: #Predicate { $0.identity == identity }
        )
        descriptor.fetchLimit = 1
        return try? context.fetch(descriptor).first
    }

    private func prune(before cutoff: Date) {
        guard let context else { return }
        do {
            try context.delete(
                model: DiscoveredServiceRecord.self,
                where: #Predicate { $0.lastSeenAt < cutoff }
            )
            save()
        } catch {
            logger.error("Failed to prune the discovery history: \(error.localizedDescription)")
        }
    }

    private func save() {
        guard let context, context.hasChanges else { return }
        do {
            try context.save()
        } catch {
            logger.error("Failed to save the discovery history: \(error.localizedDescription)")
        }
    }
}
