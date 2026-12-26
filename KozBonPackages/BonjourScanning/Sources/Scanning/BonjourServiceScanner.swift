//
//  BonjourServiceScanner.swift
//  KozBon
//
//  Copyright © 2016-present Kozinga. All rights reserved.
//

import Foundation
import BonjourCore
import BonjourModels
import BonjourStorage

// MARK: - BonjourServiceScannerDelegate

/// Delegate protocol for receiving Bonjour service scanner lifecycle events.
@MainActor
public protocol BonjourServiceScannerDelegate: AnyObject, Sendable {
    /// Called when a new service is discovered on the network.
    func didAdd(service: BonjourService)
    /// Called when a previously discovered service is no longer available.
    func didRemove(service: BonjourService)
    /// Called when the scanner resets, indicating all previous results are invalidated.
    func didReset()
    /// Called when a scan operation fails for a particular service type.
    func didFailWithError(description: String)
}

// MARK: - BonjourServiceScanner

/// Aggregates discovery results from multiple ``BonjourServiceTypeScanner`` instances,
/// one per registered service type.
///
/// The scanner creates a ``BonjourServiceTypeScanner`` for every known ``BonjourServiceType``
/// and forwards discovery events through its ``delegate``. Use the ``shared`` singleton
/// for production scanning.
@MainActor
public final class BonjourServiceScanner: BonjourServiceScannerDelegate,
                                          BonjourHostResolutionDelegate {

    /// Creates a scanner.
    ///
    /// - Parameter discoveryHistory: Where every sighting is recorded
    ///   across launches. `nil` records nothing.
    public init(discoveryHistory: DiscoveryHistoryStore? = nil) {
        self.discoveryHistory = discoveryHistory
    }

    // MARK: - Properties

    private var typeScanners: [BonjourServiceTypeScanner] = []
    private var services: Set<BonjourService> = Set()
    private let logger: Loggable = Logger(category: "BonjourServiceScanner")
    private let discoveryHistory: DiscoveryHistoryStore?

    /// The delegate that receives service discovery lifecycle events.
    public weak var delegate: BonjourServiceScannerDelegate?

    // MARK: - Service Browser State

    private var browserState: BonjourServiceBrowserState {
        for serviceBrowser in self.typeScanners where serviceBrowser.state.isSearching {
            return .searching
        }
        return .stopped
    }

    // MARK: - Resolving Addresses

    private var isResolvingFoundServiceAddresses: Bool {
        for service in self.services where service.isResolving {
            return true
        }
        return false
    }

    // MARK: - Completed Discovery Process

    /// Whether any type scanner is actively searching or any discovered service is still resolving its address.
    public var isProcessing: Bool {
        return self.browserState.isSearching || self.isResolvingFoundServiceAddresses
    }

    // MARK: - Services

    private func reset() {
        for browser in self.typeScanners {
            browser.reset()
        }
        // Clear the array so subsequent `startScan` calls don't
        // accumulate scanners from prior cycles. Without this,
        // each refresh on the Discover tab silently doubled the
        // number of `NetServiceBrowser` instances driving the
        // network — visible on long-running sessions as
        // increasing CPU per refresh and memory growth that
        // never released.
        self.typeScanners.removeAll(keepingCapacity: true)
        self.didReset()
    }

    // MARK: - Start / Stop

    /// Starts scanning for all known Bonjour service types on the local network.
    ///
    /// Resets any previous scan state, creates a ``BonjourServiceTypeScanner`` for each
    /// registered service type, and additionally creates scanners for any user-published
    /// service types not already in the library.
    ///
    /// - Parameter publishedServices: Services published by the user, used to ensure their
    ///   types are also scanned even if not in the built-in library.
    public func startScan(publishedServices: Set<BonjourService> = []) {
        self.logger.debug("Starting scan")

        // First reset all the scanners
        self.reset()

        // Populate service browsers with existing service types
        let allServiceTypes = BonjourServiceType.fetchAll()
        for serviceType in allServiceTypes {

            let serviceBrowser = BonjourServiceTypeScanner(serviceType: serviceType, domain: "")
            serviceBrowser.delegate = self
            self.typeScanners.append(serviceBrowser)
        }

        // Populate service browsers with user-published service types
        for publishedService in publishedServices where
            !BonjourServiceType.exists(serviceTypes: allServiceTypes, fullType: publishedService.serviceType.fullType) {
            let serviceBrowser = BonjourServiceTypeScanner(
                serviceType: publishedService.serviceType,
                domain: publishedService.service.domain
            )
            serviceBrowser.delegate = self
            self.typeScanners.append(serviceBrowser)
        }

        self.logger.debug("Starting scan with \(self.typeScanners.count) type scanners")

        for scanner in self.typeScanners {
            scanner.startScan()
        }
    }

    /// Stops all active type scanners.
    public func stopScan() {
        for typeScanner in self.typeScanners {
            typeScanner.stopScan()
        }
    }

    // MARK: - BonjourServiceScannerDelegate

    public func didAdd(service: BonjourService) {
        self.services.update(with: service)
        self.recordSighting(of: service)

        // Browsing yields the DNS-SD instance name; `hostName` stays
        // empty until the service resolves. Consumers group and title
        // rows by host, and instance names differ per service type on
        // one device (`_raop` prefixes the MAC), so without this a
        // single device reads as several. Resolving here rather than
        // in a view model keeps it on the live scanner — the mocks
        // stay offline, and the detail screen keeps sole ownership of
        // each service's `MyNetServiceDelegate` slot.
        service.hostResolutionDelegate = self
        service.resolveHostIfNeeded()

        self.delegate?.didAdd(service: service)
    }

    // MARK: - BonjourHostResolutionDelegate

    /// Re-announces a service once its host is known.
    ///
    /// `NetService` fills `hostName` in outside Swift's observation,
    /// so re-firing `didAdd` is what lets a list pick the new value
    /// up — the same path a rediscovery already takes.
    public func serviceDidResolveHost(_ service: BonjourService) {
        guard self.services.contains(service) else { return }
        self.delegate?.didAdd(service: service)
    }

    // MARK: - Discovery History

    /// Writes the sighting to the cross-launch history. Done here, on
    /// the live scanner, so the mock scanners and Siri's one-shot
    /// scans never touch it.
    private func recordSighting(of service: BonjourService) {
        self.discoveryHistory?.recordSighting(
            identity: service.logicalIdentity,
            serviceName: service.service.name,
            serviceType: service.service.type,
            domain: service.service.domain,
            at: .now
        )
    }

    public func didRemove(service: BonjourService) {
        self.services.remove(service)
        self.delegate?.didRemove(service: service)
    }

    public func didReset() {
        self.services.removeAll()
        self.delegate?.didReset()
    }

    public func didFailWithError(description: String) {
        self.delegate?.didFailWithError(description: description)
    }
}
