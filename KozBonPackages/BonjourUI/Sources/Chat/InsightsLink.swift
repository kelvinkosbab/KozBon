//
//  InsightsLink.swift
//  BonjourUI
//
//  Copyright © 2016-present Kozinga. All rights reserved.
//

import SwiftUI
import BonjourAI
import BonjourAIAnthropic
import BonjourAIGemini
import BonjourAIOpenAI
import BonjourAIApple
import BonjourAICore
import BonjourCore
import BonjourLocalization
import BonjourStorage

#if canImport(UIKit)
import UIKit
#endif

// MARK: - InsightsLink

/// A compact Liquid Glass Insights capsule for detail screens.
///
/// The long-press ``InsightsContextMenuItems`` is easy to miss, so
/// the discovered-service and library detail screens also show
/// Insights as a small centred capsule just below their header. The glass
/// separates it from the ambient wash, and the label takes the
/// selected assistant's chat colours (``AmbientMeshPalette/chat(_:)``)
/// so it reads as that assistant's entry point.
///
/// It resolves the same states as the context menu: an Insights
/// capsule, an "Enable Apple Intelligence" or "Sign in to …" call
/// to action, or nothing at all when AI is off or the device can't
/// run the selected backend.
///
/// Renders a bare list row with no section of its own, so place it
/// in the header's section to keep it tight under the header. Once
/// it scrolls away, the screen shows the ``Style/toolbar`` variant
/// in the navigation bar instead.
struct InsightsLink: View {

    /// How the link is drawn.
    enum Style {
        /// The glass capsule list row under a detail header.
        case capsule
        /// An icon-only navigation bar button.
        case toolbar
    }

    /// The steps of the capsule's first-appearance reveal.
    enum RevealPhase: Equatable {
        /// Only the icon.
        case iconOnly
        /// The title is in; the colours haven't swept yet.
        case expanded
        /// The colour sweep has played. The resting state.
        case settled
    }

    @Environment(\.preferencesStore) private var preferencesStore
    @Environment(\.aiCloudCredentialsStore) private var credentialsStore
    @Environment(\.openURL) private var openURL
    @Environment(\.colorSchemeContrast) private var colorSchemeContrast
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private let style: Style
    private let action: () -> Void

    /// How far the capsule's reveal has got. Owned by the detail
    /// screen so the reveal plays only the first time the capsule
    /// appears there, even if the list row is recreated after
    /// scrolling.
    @Binding private var revealPhase: RevealPhase

    /// Bumped when Insights opens; drives a `.medium` impact.
    @State private var explainTapCount = 0

    /// Bumped by the enable / sign-in calls to action; drives a
    /// lighter impact, since they leave the screen rather than open
    /// Insights.
    @State private var callToActionTapCount = 0

    /// Creates the Insights link.
    ///
    /// - Parameters:
    ///   - style: The capsule list row, or the navigation bar button.
    ///   - revealPhase: The capsule's reveal progress. Pass
    ///     `.iconOnly` on first show to play the reveal; the link
    ///     advances it to `.settled`. Ignored by the toolbar style.
    ///   - action: Presents the Insights sheet. The link plays its
    ///     own `.medium` impact, so callers add no haptic.
    init(
        style: Style = .capsule,
        revealPhase: Binding<RevealPhase> = .constant(.settled),
        action: @escaping () -> Void
    ) {
        self.style = style
        self._revealPhase = revealPhase
        self.action = action
    }

    var body: some View {
        content
            // Declarative haptics, like the chat's submit tap. SwiftUI
            // plays them where the hardware has a Taptic Engine and
            // skips them elsewhere, so no platform gating is needed.
            .sensoryFeedback(.impact(weight: .medium), trigger: explainTapCount)
            .sensoryFeedback(.impact(weight: .light), trigger: callToActionTapCount)
    }

    @ViewBuilder
    private var content: some View {
        switch state {
        case .explain(let backend):
            control(title: Strings.Insights.learnMore, backend: backend) {
                explainTapCount += 1
                action()
            }
            .accessibilityIdentifier(style == .toolbar ? "insights_toolbar_button" : "insights_link")

        case .enableAppleIntelligence:
            control(title: Strings.Insights.enableAppleIntelligence, backend: .appleIntelligence) {
                callToActionTapCount += 1
                openAppleIntelligenceSettings()
            }

        case .signIn(let backend, let provider):
            control(title: Self.signInTitle(for: provider), backend: backend) {
                callToActionTapCount += 1
                NotificationCenter.default.post(
                    name: .aiCloudSignInRequested,
                    object: nil,
                    userInfo: [aiCloudSignInRequestedProviderKey: provider.rawValue]
                )
            }

        case .hidden:
            EmptyView()
        }
    }

    // MARK: - Controls

    @ViewBuilder
    private func control(
        title: LocalizedStringResource,
        backend: AIBackend,
        perform: @escaping () -> Void
    ) -> some View {
        switch style {
        case .capsule:
            capsule(title: title, backend: backend, perform: perform)
        case .toolbar:
            toolbarButton(title: title, backend: backend, perform: perform)
        }
    }

    /// The backend's icon alone, in the same colours as the capsule
    /// label. The title stays on the label for VoiceOver.
    private func toolbarButton(
        title: LocalizedStringResource,
        backend: AIBackend,
        perform: @escaping () -> Void
    ) -> some View {
        Button(action: perform) {
            Label {
                Text(title)
            } icon: {
                backend.icon
                    .foregroundStyle(labelStyle(for: backend))
            }
            .labelStyle(.iconOnly)
        }
    }

    private func capsule(
        title: LocalizedStringResource,
        backend: AIBackend,
        perform: @escaping () -> Void
    ) -> some View {
        Button(action: perform) {
            HStack(spacing: 6) {
                backend.icon
                if revealPhase != .iconOnly {
                    Text(title)
                        .lineLimit(1)
                        .transition(
                            .asymmetric(
                                insertion: .opacity.combined(with: .offset(x: -8)),
                                removal: .opacity
                            )
                        )
                }
            }
            .font(.subheadline.weight(.semibold))
            .modifier(
                SweepingLabelStyle(
                    accents: AmbientMeshPalette.chatAccents(for: backend),
                    solid: colorSchemeContrast == .increased ? backend.accentColor : nil,
                    // One full colour period, leading to trailing, once
                    // the expand settles. It starts and ends on the
                    // resting gradient, so there's no jump either side.
                    progress: revealPhase == .settled ? 1 : 0
                )
            )
            .padding(.horizontal, revealPhase == .iconOnly ? 10 : 14)
            .padding(.vertical, 8)
        }
        // The title is read even while only the icon shows.
        .accessibilityLabel(Text(title))
        .buttonStyle(InsightsCapsuleButtonStyle(tint: backend.accentColor))
        .task { await reveal() }
        .frame(maxWidth: .infinity, minHeight: 44)
        .dynamicTypeSize(...DynamicTypeSize.accessibility2)
        .listRowBackground(Color.clear)
        .listRowSeparator(.hidden)
        .listRowInsets(EdgeInsets(top: 12, leading: 8, bottom: 4, trailing: 8))
    }

    /// Icon first, then the title slides in, then the colours sweep:
    /// a short beat so the icon registers, the capsule widens as the
    /// text fades in, and once that settles the label's gradient
    /// flows once from leading to trailing. Under Reduce Motion the
    /// full label shows at once with no sweep. `.task` cancels if the
    /// row scrolls away during the first beat, so the reveal replays
    /// on its next appearance instead of finishing off screen.
    private func reveal() async {
        guard revealPhase != .settled else { return }
        guard !reduceMotion else {
            revealPhase = .settled
            return
        }
        if revealPhase == .iconOnly {
            do {
                try await Task.sleep(for: .milliseconds(450))
            } catch {
                return
            }
        }
        withAnimation(.smooth(duration: 0.6)) {
            revealPhase = .expanded
        } completion: {
            withAnimation(.easeInOut(duration: 1.2)) {
                revealPhase = .settled
            }
        }
    }

    /// The chat wash's colours as a gradient, or the backend's solid
    /// accent under Increase Contrast — the lighter gradient stops
    /// don't hold contrast on glass.
    private func labelStyle(for backend: AIBackend) -> AnyShapeStyle {
        if colorSchemeContrast == .increased {
            return AnyShapeStyle(backend.accentColor)
        }
        return AnyShapeStyle(
            LinearGradient(
                colors: AmbientMeshPalette.chatAccents(for: backend),
                startPoint: .leading,
                endPoint: .trailing
            )
        )
    }

    // MARK: - State

    private var state: InsightsButtonState {
        let backend = preferencesStore.aiBackend
        return InsightsButtonState.resolve(
            aiAnalysisEnabled: preferencesStore.aiAnalysisEnabled,
            backend: backend,
            appleIntelligenceAvailability: AppleIntelligenceSupport.availability,
            hasAPIKey: backend.cloudProvider.map { credentialsStore.hasAPIKey(for: $0) } ?? false,
            canOpenAppleIntelligenceSettings: Self.canOpenAppleIntelligenceSettings
        )
    }

    private static func signInTitle(for provider: AICloudProvider) -> LocalizedStringResource {
        switch provider {
        case .gemini:
            return Strings.Insights.signInToGemini
        case .openai:
            return Strings.Insights.signInToOpenAI
        case .anthropic, .github:
            return Strings.Insights.signInToClaude
        }
    }

    // MARK: - Apple Intelligence Settings

    /// visionOS has no public Apple Intelligence settings deep link,
    /// so the CTA would dead-end there. Matches `AIContextMenuItems`.
    private static var canOpenAppleIntelligenceSettings: Bool {
        #if os(visionOS)
        false
        #else
        true
        #endif
    }

    private func openAppleIntelligenceSettings() {
        #if os(iOS)
        if let url = URL(string: UIApplication.openSettingsURLString) {
            openURL(url)
        }
        #elseif os(macOS)
        if let url = URL(string: "x-apple.systempreferences:com.apple.preference.appleintelligencea") {
            openURL(url)
        }
        #endif
    }
}

// MARK: - InsightsCapsuleButtonStyle

/// Interactive Liquid Glass capsule, lightly tinted with the
/// assistant's accent. Mirrors the chat suggestion chips; the label
/// dims while pressed so feedback survives Reduce Motion.
private struct InsightsCapsuleButtonStyle: ButtonStyle {

    let tint: Color

    @ViewBuilder
    func makeBody(configuration: Configuration) -> some View {
        let capsule = configuration.label
            .opacity(configuration.isPressed ? 0.6 : 1.0)
            .animation(.easeOut(duration: 0.12), value: configuration.isPressed)
            #if os(visionOS)
            .glassBackgroundEffect(in: Capsule(style: .continuous))
            #else
            .glassEffect(.regular.tint(tint.opacity(0.15)).interactive(), in: Capsule(style: .continuous))
            #endif
            .contentShape(.capsule)

        #if !os(macOS)
        capsule.hoverEffect(.highlight)
        #else
        capsule
        #endif
    }
}

// MARK: - SweepingLabelStyle

/// Fills the capsule label with the assistant's gradient and, as
/// `progress` animates from 0 to 1, slides the colours one full
/// period from leading to trailing.
///
/// The gradient is the accents mirrored and repeated (a→c→a→c) over
/// three label widths, so the visible slice is the resting a→c at
/// both ends of the sweep. `Animatable` makes SwiftUI rebuild the
/// gradient each frame; a `LinearGradient` in a shape style won't
/// interpolate its end points on its own.
private struct SweepingLabelStyle: ViewModifier, Animatable {

    let accents: [Color]
    /// Increase Contrast's solid accent, which replaces the gradient
    /// and the sweep.
    let solid: Color?
    // `nonisolated` so the `Animatable` witness below can reach it;
    // the modifier is otherwise main-actor isolated through
    // `ViewModifier`.
    nonisolated var progress: Double

    nonisolated var animatableData: Double {
        get { progress }
        set { progress = newValue }
    }

    func body(content: Content) -> some View {
        if let solid {
            content.foregroundStyle(solid)
        } else {
            content.foregroundStyle(gradient)
        }
    }

    private var gradient: LinearGradient {
        let colors = accents + accents.reversed().dropFirst() + accents.dropFirst()
        let shift = 2 * progress
        return LinearGradient(
            colors: colors,
            startPoint: UnitPoint(x: -2 + shift, y: 0.5),
            endPoint: UnitPoint(x: 1 + shift, y: 0.5)
        )
    }
}

// MARK: - InsightsButtonState

/// What ``InsightsLink`` shows for a given backend setup.
enum InsightsButtonState: Equatable {
    /// Insights is ready on this backend.
    case explain(AIBackend)
    /// Apple Intelligence is supported but off or still downloading.
    case enableAppleIntelligence
    /// A cloud backend is selected but has no API key yet.
    case signIn(AIBackend, AICloudProvider)
    /// AI is off, or the device can't run the selected backend.
    case hidden

    static func resolve(
        aiAnalysisEnabled: Bool,
        backend: AIBackend,
        appleIntelligenceAvailability: AppleIntelligenceSupport.AvailabilityState,
        hasAPIKey: Bool,
        canOpenAppleIntelligenceSettings: Bool
    ) -> InsightsButtonState {
        guard aiAnalysisEnabled else { return .hidden }

        guard let provider = backend.cloudProvider else {
            switch appleIntelligenceAvailability {
            case .available:
                return .explain(backend)
            case .deviceNotEligible:
                return .hidden
            case .appleIntelligenceDisabled, .modelNotReady, .otherUnavailable:
                return canOpenAppleIntelligenceSettings ? .enableAppleIntelligence : .hidden
            }
        }

        return hasAPIKey ? .explain(backend) : .signIn(backend, provider)
    }
}
