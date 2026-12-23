//
//  AnthropicModel.swift
//  BonjourAIAnthropic
//
//  Copyright © 2016-present Kozinga. All rights reserved.
//

import Foundation
import BonjourAICore

// MARK: - AnthropicModel

/// The Claude models compiled into the binary as an offline floor.
///
/// The Settings picker is driven by the live catalog
/// (``AnthropicModelCatalog``); this enum is what the picker falls
/// back to when the catalog can't be fetched, and it supplies the
/// default selection.
///
/// Stored in user preferences via ``rawValue`` (a stable API
/// identifier), surfaced to users via ``displayName`` and
/// ``shortDescription`` (both localizable in the UI layer; the
/// strings here are English fallbacks for log output and tests).
///
/// Three named tiers cover the quality-vs-latency trade-off. When
/// Anthropic retires a model, update the case here and add the
/// retired identifier to
/// ``AICloudProvider/retiredModelIdentifiers`` so stored
/// preferences that still name it move to the default.
public enum AnthropicModel: String, Sendable, CaseIterable, Codable, Identifiable {

    /// The most capable Claude model. Slowest first-token latency
    /// and highest per-token cost; appropriate for users who care
    /// more about answer quality than response speed.
    ///
    /// Opus 5.6 requires 30-day data retention; an organization on
    /// zero data retention gets a 400 and should pick Opus 5.5
    /// from the live catalog instead.
    case opus = "claude-opus-5-6"

    /// The balanced default. Strong reasoning, lower cost per
    /// token than Opus, faster first-token latency. The model the
    /// Settings UI picks for users who haven't explicitly chosen.
    case sonnet = "claude-sonnet-5-6"

    /// The fastest, cheapest tier. Great for short, structured
    /// answers (per-service Insights, the long-press explainer).
    case haiku = "claude-haiku-5-5"

    // MARK: - Identifiable

    public var id: String { rawValue }

    // MARK: - Defaults

    /// The model used when the user hasn't explicitly picked one.
    ///
    /// `sonnet` is the right default for KozBon's mix of "explain
    /// this service in two sentences" (short, easy) and "what
    /// devices are on my network?" (multi-turn reasoning).
    ///
    /// Must agree with ``AICloudProvider/defaultModelIdentifier``
    /// for `.anthropic`; `AnthropicModelTests` enforces that.
    public static let `default`: AnthropicModel = .sonnet

    /// Returns the model matching the given identifier, or
    /// ``default`` when the identifier doesn't match a known case.
    public static func resolved(rawValue: String?) -> AnthropicModel {
        guard let rawValue, let model = AnthropicModel(rawValue: rawValue) else {
            return .default
        }
        return model
    }

    // MARK: - Version

    /// Marketing version of the model (e.g. `"5.6"`).
    ///
    /// Separate from ``rawValue`` (which carries the dash-cased
    /// API identifier `claude-sonnet-5-6`) so the UI can surface
    /// a human-readable version next to the model name without
    /// parsing the API identifier. Bumping a version is a one-line
    /// edit here plus the matching ``rawValue`` change and the
    /// `settings_ai_cloud_model_*` catalog entries.
    public var version: String {
        switch self {
        case .opus, .sonnet: return "5.6"
        case .haiku:         return "5.5"
        }
    }

    // MARK: - Display

    /// English display name used in logs and tests, including the
    /// marketing version. The UI layer localizes via
    /// `Strings.Settings.aiCloudModelOpus` / `…Sonnet` / `…Haiku`,
    /// which encode the same name + version pair through the
    /// String Catalog so translators don't have to manage version
    /// numbers across locales.
    public var displayName: String {
        switch self {
        case .opus:   return "Claude Opus \(version)"
        case .sonnet: return "Claude Sonnet \(version)"
        case .haiku:  return "Claude Haiku \(version)"
        }
    }

    /// English one-line summary used in logs and tests. The UI
    /// layer localizes via the Strings facade.
    public var shortDescription: String {
        switch self {
        case .opus:   return "Most capable, slowest, highest cost."
        case .sonnet: return "Balanced — recommended for most users."
        case .haiku:  return "Fastest, lowest cost, for short answers."
        }
    }
}
