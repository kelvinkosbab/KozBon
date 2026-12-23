//
//  AICloudProvider.swift
//  BonjourAICore
//
//  Copyright © 2016-present Kozinga. All rights reserved.
//

import Foundation
import BonjourLocalization

// MARK: - AICloudProvider

/// The set of cloud-hosted AI providers KozBon can route requests to.
///
/// Defined as an enum (rather than a string preference) so each
/// provider gets compile-time enforcement everywhere it surfaces:
/// the credentials store, the model picker, the factory routing.
/// Adding a new provider is a single new
/// case here, plus the implementations of the matching session and
/// explainer types.
///
/// ADR 0005 documents why this layer exists — KozBon's default is
/// still on-device Apple Foundation Models, and the cloud surface
/// is strictly opt-in.
public enum AICloudProvider: String, Sendable, CaseIterable, Codable, Identifiable {

    /// Stable identity for SwiftUI's `.sheet(item:)` and friends.
    /// The raw value doubles as the identifier since each case
    /// is unique and stable across launches.
    public var id: String { rawValue }

    /// Anthropic's Claude family. The user supplies their own API
    /// key from `console.anthropic.com`; KozBon never operates the
    /// key.
    case anthropic

    /// Google's Gemini family, via the Gemini Developer API
    /// (`generativelanguage.googleapis.com`). The user supplies
    /// their own API key from Google AI Studio; KozBon never
    /// operates the key.
    ///
    /// Deliberately the Developer API rather than Vertex AI —
    /// Vertex authenticates with service-account OAuth, which the
    /// paste-an-API-key flow in Settings can't express.
    case gemini

    /// OpenAI's GPT family, via the Responses API
    /// (`api.openai.com`). The user supplies their own API key from
    /// `platform.openai.com`; KozBon never operates the key. A
    /// ChatGPT subscription doesn't include API access, which is
    /// why the sign-in copy says so.
    case openai

    /// GitHub Models — OpenAI-compatible inference endpoint
    /// (`models.inference.ai.azure.com`) brokered by GitHub. The
    /// user supplies a GitHub Personal Access Token from
    /// `github.com/settings/tokens`; KozBon never operates the
    /// token.
    case github

    /// Localized user-facing name for this provider, suitable for
    /// confirmation dialogs and error messages that reference a
    /// specific cloud backend. Mirrors ``AIBackend/displayName``
    /// for the cloud cases.
    public var displayName: LocalizedStringResource {
        switch self {
        case .anthropic:
            return Strings.Settings.aiBackendAnthropic
        case .gemini:
            return Strings.Settings.aiBackendGemini
        case .openai:
            return Strings.Settings.aiBackendOpenAI
        case .github:
            return Strings.Settings.aiBackendGitHub
        }
    }

    /// The model identifier to fall back on when nothing usable is
    /// stored for this provider.
    ///
    /// Lives here rather than on each provider's model enum so the
    /// provider-agnostic preferences bridge can resolve a default
    /// without importing every provider module. Each provider's
    /// own `Model.default` must agree with this — enforced by a
    /// test in that provider's module.
    public var defaultModelIdentifier: String {
        switch self {
        case .anthropic:
            return "claude-sonnet-5-6"
        case .gemini:
            return "gemini-3.8-flash"
        case .openai:
            return "gpt-6.2-sol"
        case .github:
            // Retired 2026-07-30; the case survives only so
            // Settings can delete the stranded token.
            return ""
        }
    }

    /// Model identifiers this provider no longer serves, which a
    /// stored preference may still name.
    ///
    /// ``PreferencesStore/aiCloudModelIdentifier(for:)`` reads any
    /// of these as ``defaultModelIdentifier``, so a user whose
    /// stored choice (or whose old default, which `UserPreferences`
    /// persisted verbatim) was retired moves to the current default
    /// without opening Settings. Without this, every request to a
    /// retired Claude model fails with a 404.
    ///
    /// Only list an identifier once the provider has stopped serving
    /// it as that model. Anything else is left alone: a stored
    /// identifier this binary doesn't recognize may simply be newer
    /// than the build.
    public var retiredModelIdentifiers: Set<String> {
        switch self {
        case .anthropic:
            // Retired on the Claude API: Sonnet 4.5 on 2026-11-30,
            // Opus 4.1 on 2026-08-05, Sonnet 4 and Opus 4 on
            // 2026-06-15. Each with and without its snapshot date.
            return [
                "claude-sonnet-4-5", "claude-sonnet-4-5-20250929",
                "claude-opus-4-1", "claude-opus-4-1-20250805",
                "claude-sonnet-4-0", "claude-sonnet-4-20250514",
                "claude-opus-4-0", "claude-opus-4-20250514"
            ]
        case .gemini:
            // Not formally retired, but since 2026-12-01 Google
            // reroutes 2.5 Pro to 3.8 Flash and 2.5 Flash to 3.5
            // Flash-Lite, and new keys can't call them at all.
            // 2.5 Flash-Lite still answers as itself, so a user who
            // picked it keeps it.
            return ["gemini-2.5-pro", "gemini-2.5-flash"]
        case .openai, .github:
            return []
        }
    }
}
