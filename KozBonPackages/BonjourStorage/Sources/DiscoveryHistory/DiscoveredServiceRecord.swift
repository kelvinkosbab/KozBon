//
//  DiscoveredServiceRecord.swift
//  BonjourStorage
//
//  Copyright © 2016-present Kozinga. All rights reserved.
//

import Foundation
import SwiftData

// MARK: - DiscoveredServiceRecord

/// SwiftData row remembering one Bonjour service across launches.
///
/// One row per DNS-SD logical identity (`name|type|domain`, the same
/// key as `BonjourService.id`), so a device seen on every launch keeps
/// a single row whose dates move forward. Written only by
/// ``DiscoveryHistoryStore``.
@Model
public final class DiscoveredServiceRecord {

    /// The service's DNS-SD logical identity, `name|type|domain`.
    @Attribute(.unique) public var identity: String

    /// The advertised instance name (`NetService.name`).
    public var serviceName: String

    /// The full service type, such as `_http._tcp.`.
    public var serviceType: String

    /// The domain the service was found in, usually `local.`.
    public var domain: String

    /// The first time any scan saw this service.
    public var firstSeenAt: Date

    /// The most recent time any scan saw this service.
    public var lastSeenAt: Date

    /// Creates a record for a service seen for the first time.
    public init(
        identity: String,
        serviceName: String,
        serviceType: String,
        domain: String,
        seenAt: Date
    ) {
        self.identity = identity
        self.serviceName = serviceName
        self.serviceType = serviceType
        self.domain = domain
        self.firstSeenAt = seenAt
        self.lastSeenAt = seenAt
    }
}
