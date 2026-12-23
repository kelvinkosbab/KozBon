//
//  AnthropicOutputConfig.swift
//  BonjourAIAnthropic
//
//  Copyright © 2016-present Kozinga. All rights reserved.
//

import Foundation

// MARK: - AnthropicOutputConfig

/// The `output_config` object of a Messages request.
///
/// KozBon uses it only for `effort`. Claude 5 models always think
/// before answering, and that thinking counts against
/// `max_tokens`. Their default effort (`medium` on the 5.6 models)
/// spends far more of a short budget than a question like "what is
/// `_ipp._tcp`?" needs, and can leave no room for the answer.
/// `low` keeps the answers quick and the budget for visible text.
public struct AnthropicOutputConfig: Sendable, Equatable, Encodable {

    /// `low`, `medium`, `high`, `xhigh`, or `max`.
    public let effort: String

    public init(effort: String) {
        self.effort = effort
    }

    // MARK: - Per-Model Setting

    /// The output config to send for `model`, or `nil` to omit it.
    ///
    /// Sending `effort` to a model that doesn't accept it fails the
    /// whole request (Sonnet 4.5 and Haiku 4.5 reject it), so it's
    /// sent only to families known to support it: Opus 4.5 and
    /// later, Sonnet 4.6 and later, Haiku 5 and later, and every
    /// Fable and Mythos model. An identifier this method can't
    /// parse gets nothing.
    public static func forModel(_ model: String) -> AnthropicOutputConfig? {
        // `claude-<family>-<major>[-<minor>][-<snapshot date>]`
        let parts = model.lowercased().split(separator: "-").map(String.init)
        guard parts.count >= 3, parts[0] == "claude" else { return nil }

        let family = parts[1]
        if family == "fable" || family == "mythos" {
            return low
        }

        guard let major = Int(parts[2]) else { return nil }
        // A long numeric part is a snapshot date, not a minor
        // version (`claude-sonnet-4-20250514` is Sonnet 4.0).
        let minor = parts.count > 3 && parts[3].count <= 2 ? Int(parts[3]) ?? 0 : 0
        let version = major * 100 + minor

        let minimumVersion: Int
        switch family {
        case "opus":   minimumVersion = 405
        case "sonnet": minimumVersion = 406
        case "haiku":  minimumVersion = 500
        default:       return nil
        }
        return version >= minimumVersion ? low : nil
    }

    /// The setting KozBon sends: short answers to network
    /// questions don't benefit from deeper thinking.
    static let low = AnthropicOutputConfig(effort: "low")
}
