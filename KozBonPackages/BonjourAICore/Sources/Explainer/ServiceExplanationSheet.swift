//
//  ServiceExplanationSheet.swift
//  BonjourAICore
//
//  Copyright © 2016-present Kozinga. All rights reserved.
//

import SwiftUI
import BonjourCore
import BonjourModels
import BonjourLocalization
import BonjourStorage
import InternetConnectivity

// MARK: - ServiceExplanationSheet

/// A bottom sheet that displays an AI-generated explanation of a Bonjour service.
///
/// Streams a personalized explanation through whatever
/// ``BonjourServiceExplainerProtocol`` the environment provides
/// (on-device Apple FoundationModels via ``BonjourAIApple`` or
/// Anthropic Claude via ``BonjourAIAnthropic``), falling back to
/// a local explainer if none is injected.
public struct ServiceExplanationSheet: View {

    /// The subject to explain — a discovered service, a service
    /// type from the library, or a "What's New" release highlight.
    @MainActor
    enum Subject {
        case service(BonjourService, isPublished: Bool)
        case serviceType(BonjourServiceType)
        case releaseHighlight(version: String, text: String)

        /// SF Symbol shown in the sheet header. Service subjects
        /// reuse their type's glyph; a release highlight gets a
        /// neutral "sparkles" announcement icon.
        var iconSystemName: String {
            switch self {
            case .service(let service, _):
                service.serviceType.imageSystemName
            case .serviceType(let serviceType):
                serviceType.imageSystemName
            case .releaseHighlight:
                "sparkles"
            }
        }

        /// Header title — the service / type name, or the localized
        /// "What's New" label for a release highlight.
        var displayName: String {
            switch self {
            case .service(let service, _):
                service.service.name
            case .serviceType(let serviceType):
                serviceType.name
            case .releaseHighlight:
                String(localized: Strings.Settings.whatsNew)
            }
        }

        /// Header subtitle — the full DNS-SD type for services, or
        /// the verbatim highlight bullet for a release. `nil` is
        /// never returned today but keeps the header rendering
        /// defensive.
        var subtitle: String? {
            switch self {
            case .service(let service, _):
                service.serviceType.fullType
            case .serviceType(let serviceType):
                serviceType.fullType
            case .releaseHighlight(_, let text):
                text
            }
        }
    }

    @Environment(\.dismiss) private var dismiss
    @Environment(\.serviceExplainer) private var injectedExplainer
    @Environment(\.preferencesStore) private var preferencesStore
    @Environment(\.internetConnectivity) private var internetConnectivity
    @Environment(\.explanationSheetStyle) private var sheetStyle
    @Environment(\.colorSchemeContrast) private var colorSchemeContrast

    private let subject: Subject
    // Fallback when `@Environment(\.serviceExplainer)` is not
    // injected. Production always injects a real backend via the
    // routing factories; the mock here covers SwiftUI previews
    // and any caller that forgets to provide one.
    @State private var localExplainer = MockBonjourServiceExplainer()

    /// Fires a subtle haptic tap as each new sentence lands from the
    /// streaming explanation. Mirrors the chat view's behavior so both
    /// "model is streaming" surfaces feel identical. See
    /// `SentenceHapticTracker` for the detection rules.
    @State private var sentenceHapticTracker = SentenceHapticTracker()

    /// Set once an explanation streams to completion, so regaining a
    /// connection doesn't regenerate an answer the user already has.
    @State private var didFinishExplaining = false

    /// The active explainer — uses the injected one if available, otherwise the local instance.
    private var explainer: any BonjourServiceExplainerProtocol {
        injectedExplainer ?? localExplainer
    }

    /// A cloud explainer can't start (or restart) without internet;
    /// the on-device one never waits on this.
    private var isOffline: Bool {
        !internetConnectivity.canSatisfy(explainer.connectivityRequirement)
    }

    public init(service: BonjourService, isPublished: Bool = false) {
        self.subject = .service(service, isPublished: isPublished)
    }

    public init(serviceType: BonjourServiceType) {
        self.subject = .serviceType(serviceType)
    }

    /// Explains what a single "What's New" release highlight means
    /// for the user.
    ///
    /// - Parameters:
    ///   - releaseHighlight: The verbatim highlight bullet.
    ///   - version: The marketing version it belongs to (e.g. "4.6").
    public init(releaseHighlight: String, version: String) {
        self.subject = .releaseHighlight(version: version, text: releaseHighlight)
    }

    public var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    // Subject header — service / type glyph + name,
                    // or the sparkles icon + "What's New" + the
                    // highlight text for a release insight.
                    HStack(spacing: 10) {
                        Image(systemName: subject.iconSystemName)
                            .font(.title2)
                            .foregroundStyle(subjectIconStyle)
                        VStack(alignment: .leading) {
                            Text(verbatim: subject.displayName)
                                .font(.headline)
                            if let subtitle = subject.subtitle {
                                Text(verbatim: subtitle)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                    // A release highlight subtitle is
                                    // a full sentence; cap it so a long
                                    // bullet doesn't crowd out the
                                    // streamed explanation below.
                                    .lineLimit(3)
                            }
                        }
                    }
                    .padding(.bottom, 8)
                    .frame(maxWidth: .infinity, alignment: .leading)

                    // Streaming explanation — mirrors the chat view's
                    // streaming surface so both Insights presentations feel
                    // the same:
                    //   - Pre-first-token: a shimmering "Generating…" glass
                    //     capsule, matching the chat's scanning row.
                    //   - First token onward: rendered Markdown, with the
                    //     typing indicator pinned below until streaming
                    //     ends so the user can see more is coming.
                    //   - Per-sentence haptic tap via `SentenceHapticTracker`
                    //     matches `BonjourChatView` tactile rhythm.
                    if isOffline && !didFinishExplaining {
                        offlineNotice
                    } else if let error = explainer.error {
                        Text(error)
                            .foregroundStyle(.red)
                            .accessibilityLabel(Strings.Accessibility.error(error))
                    } else if explainer.explanation.isEmpty && explainer.isGenerating {
                        // Same glass capsule and shimmer as the chat's
                        // "Scanning network…" row.
                        ShimmeringText(text: String(localized: Strings.Insights.generating))
                            .font(.subheadline)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 10)
                            .platformGlassBackground(in: Capsule())
                            .accessibilityElement(children: .ignore)
                            .accessibilityLabel(Strings.Insights.generating)
                            .accessibilityAddTraits(.isStaticText)
                    } else {
                        MarkdownContentView(explainer.explanation)
                    }

                    if explainer.isGenerating && !explainer.explanation.isEmpty {
                        // Pinned to the leading edge so the indicator
                        // reads as the "next sentence is arriving here"
                        // marker — aligned with where the next token
                        // will render — rather than a centered system
                        // spinner that feels detached from the text
                        // flow.
                        TypingIndicator()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .accessibilityLabel(Strings.Insights.generating)
                    }
                }
                .padding()
            }
            // Per-sentence haptic during streaming. `.sensoryFeedback`
            // fires once per `tickCount` increment; the tracker handles
            // detection (one tap per completed sentence, final sentence
            // ticks once on stream end). Guarded out on visionOS where
            // the modifier is 26-only and our deployment target is 2.0.
            #if !os(visionOS)
            .sensoryFeedback(.impact(weight: .light), trigger: sentenceHapticTracker.tickCount)
            #endif
            .onChange(of: explainer.explanation) { _, _ in
                forwardStreamingStateToHapticTracker()
            }
            .onChange(of: explainer.isGenerating) { _, _ in
                forwardStreamingStateToHapticTracker()
            }
            // Kept for the window title and as the fallback when no
            // sheet style is injected; the principal item covers it.
            .navigationTitle(String(localized: Strings.Insights.learnMore))
            .accessibilityIdentifier("ai_explanation_sheet")
            #if !os(macOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button {
                        dismiss()
                    } label: {
                        Label(Strings.Buttons.done, systemImage: Iconography.confirm)
                    }
                }

                if let sheetStyle {
                    #if os(visionOS)
                    ToolbarItem(placement: .principal) {
                        styledTitle(sheetStyle)
                    }
                    #else
                    // A title, not a control: no glass capsule behind it.
                    ToolbarItem(placement: .principal) {
                        styledTitle(sheetStyle)
                    }
                    .sharedBackgroundVisibility(.hidden)
                    #endif
                }

            }
        }
        // Keyed on connectivity so a sheet opened offline starts
        // generating as soon as the connection returns.
        .task(id: isOffline) {
            guard !isOffline, !didFinishExplaining else { return }
            // Both preferences now flow from the single Detail level
            // setting in Preferences. ExpertiseLevel still controls
            // tone/vocabulary directly; ResponseLength is derived from
            // it (Basic → .standard, Technical → .thorough) so the
            // two surfaces stay in sync without exposing the user to
            // a redundant second axis.
            let level = BonjourServicePromptBuilder.ExpertiseLevel(
                rawValue: preferencesStore.aiExpertiseLevel
            ) ?? .basic
            explainer.expertiseLevel = level
            explainer.responseLength = level.responseLength
            await explainSubject()
            if !Task.isCancelled, explainer.error == nil {
                didFinishExplaining = true
            }
        }
    }

    // MARK: - Title

    /// "Learn more" with the assistant's icon, in its gradient, or
    /// its solid accent under Increase Contrast. Static: the detail
    /// screen's capsule already played the reveal.
    private func styledTitle(_ style: ExplanationSheetStyle) -> some View {
        HStack(spacing: 6) {
            style.titleIcon
            Text(Strings.Insights.learnMore)
                .lineLimit(1)
        }
        .font(.headline)
        .foregroundStyle(titleShapeStyle(style))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text(Strings.Insights.learnMore))
        .accessibilityAddTraits(.isHeader)
    }

    /// KozBon blue when the app injects its style, secondary otherwise.
    private var subjectIconStyle: AnyShapeStyle {
        if let sheetStyle {
            return AnyShapeStyle(sheetStyle.subjectIconColor)
        }
        return AnyShapeStyle(.secondary)
    }

    private func titleShapeStyle(_ style: ExplanationSheetStyle) -> AnyShapeStyle {
        if colorSchemeContrast == .increased {
            return AnyShapeStyle(style.titleContrastColor)
        }
        return AnyShapeStyle(
            LinearGradient(colors: style.titleColors, startPoint: .leading, endPoint: .trailing)
        )
    }

    // MARK: - Offline

    /// Replaces the stream while a cloud explainer has no connection.
    private var offlineNotice: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label {
                Text(Strings.Connectivity.offlineTitle)
                    .font(.headline)
            } icon: {
                Image(systemName: Iconography.wifiSlash)
                    .foregroundStyle(.secondary)
                    .accessibilityHidden(true)
            }
            Text(Strings.Connectivity.offlineCloudAI)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .accessibilityElement(children: .combine)
        .accessibilityIdentifier("ai_explanation_offline")
    }

    // MARK: - Explain

    private func explainSubject() async {
        switch subject {
        case .service(let service, let isPublished):
            await explainer.explain(service: service, isPublished: isPublished)
        case .serviceType(let serviceType):
            await explainer.explain(serviceType: serviceType)
        case .releaseHighlight(let version, let text):
            await explainer.explain(releaseHighlight: text, version: version)
        }
    }

    // MARK: - Haptic Forwarding

    /// Pushes the current explainer state into the sentence-haptic
    /// tracker so `.sensoryFeedback` fires a light tap per newly
    /// completed sentence. Mirrors the chat view's approach exactly;
    /// the only difference here is there's a single response per
    /// sheet (no message-id reset needed between turns).
    private func forwardStreamingStateToHapticTracker() {
        sentenceHapticTracker.onStreamingStateChanged(
            content: explainer.explanation,
            isFinal: !explainer.isGenerating
        )
    }

}
