//
//  ServiceDiscoverySection.swift
//  KozBon
//
//  Copyright © 2016-present Kozinga. All rights reserved.
//

import SwiftUI
import BonjourLocalization
import BonjourModels
import BonjourScanning

// MARK: - ServiceDiscoverySection

/// The Discovery section at the bottom of the service detail screen.
///
/// Shows when this scan found the service, plus what the cross-launch
/// history remembers: the first time any launch saw it, and the last
/// time an earlier launch did. The history rows only appear once
/// there's an earlier launch to talk about.
struct ServiceDiscoverySection: View {

    @Environment(\.dependencies) private var dependencies

    let service: BonjourService

    var body: some View {
        Section(String(localized: Strings.Sections.discovery)) {
            let identity = service.logicalIdentity
            let history = dependencies.discoveryHistory
            TitleDetailStackView(
                title: String(localized: Strings.DetailRows.discovered),
                detail: Self.formatted(service.discoveredAt)
            )
            if let history,
               let firstSeen = history.firstSeen(identity: identity),
               firstSeen < history.sessionStart {
                TitleDetailStackView(
                    title: String(localized: Strings.DetailRows.firstSeen),
                    detail: Self.formatted(firstSeen)
                )
            }
            if let previouslySeen = history?.lastSeenBeforeThisSession(identity: identity) {
                TitleDetailStackView(
                    title: String(localized: Strings.DetailRows.previouslySeen),
                    detail: Self.formatted(previouslySeen)
                )
            }
        }
    }

    private static func formatted(_ date: Date) -> String {
        date.formatted(date: .abbreviated, time: .standard)
    }
}
