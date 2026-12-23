//
//  AnthropicOutputConfigTests.swift
//  BonjourAIAnthropic
//
//  Copyright © 2016-present Kozinga. All rights reserved.
//

import Foundation
import Testing
@testable import BonjourAIAnthropic

// MARK: - AnthropicOutputConfigTests

/// Pins which models get an `effort` setting. Sending it to a model
/// that rejects it fails the whole request, so the list errs toward
/// omitting it.
@Suite("AnthropicOutputConfig")
struct AnthropicOutputConfigTests {

    @Test(
        "Models that accept effort get `low`",
        arguments: [
            "claude-sonnet-5-6", "claude-opus-5-6", "claude-haiku-5-5",
            "claude-opus-5", "claude-sonnet-4-6", "claude-opus-4-5-20251101",
            "claude-fable-5-2", "claude-mythos-5-2"
        ]
    )
    func sendsLowEffort(model: String) {
        #expect(AnthropicOutputConfig.forModel(model) == AnthropicOutputConfig(effort: "low"))
    }

    @Test(
        "Models that reject effort, and unparseable identifiers, get nothing",
        arguments: [
            "claude-haiku-4-5", "claude-haiku-4-5-20251001", "claude-sonnet-4-5",
            "claude-sonnet-4-20250514", "claude-3-7-sonnet-20250219",
            "gpt-6.2-sol", "claude", ""
        ]
    )
    func omitsEffort(model: String) {
        #expect(AnthropicOutputConfig.forModel(model) == nil)
    }

    @Test("Every built-in model gets an effort setting")
    func builtInModelsSendEffort() {
        for model in AnthropicModel.allCases {
            #expect(AnthropicOutputConfig.forModel(model.rawValue) != nil)
        }
    }
}
