//
//  ReleaseNote.swift
//  BonjourCore
//
//  Copyright © 2016-present Kozinga. All rights reserved.
//

import Foundation

// MARK: - ReleaseNote

/// One release's worth of user-facing highlights for KozBon's
/// "What's New" surfaces.
///
/// The `version` string matches what `CFBundleShortVersionString`
/// carries at the moment of release ("4.6", "4.5", …) so the
/// `Identifiable` id is the release identity itself — no separate
/// uuid plumbing needed.
///
/// `summary` is what `WhatsNewView` displays: a short one- or
/// two-paragraph overview of the release, authored in **English**
/// and also its own key in the `BonjourLocalization` catalog,
/// resolved through `Strings.Settings.releaseSummary(_:)` with an
/// English fallback. `BonjourCore` can't see the catalog, which is
/// why the lookup happens in the view rather than here.
///
/// `highlights` are English-only, finer-grained facts for the chat
/// assistant's "what's new?" answers. They aren't displayed or
/// translated — the assistant answers in the user's language itself.
///
/// Lives in `BonjourCore` — the base module — so both the
/// `WhatsNewView` (in `BonjourUI`) and the chat prompt builder
/// (in `BonjourAICore`) can read the same source of truth. The
/// two modules don't depend on each other, so a shared ancestor
/// is the only place the data can be reached from both.
public struct ReleaseNote: Identifiable, Hashable, Sendable {

    /// User-visible marketing version this entry describes (e.g.
    /// "4.6"). Matches `CFBundleShortVersionString` at release.
    public let version: String

    /// One- or two-paragraph overview shown on the What's New page.
    /// English source text and catalog key (see type doc); paragraphs
    /// are separated by a blank line.
    public let summary: String

    /// Individual changes, most notable first within the release.
    /// English-only context for the chat assistant (see type doc).
    public let highlights: [String]

    /// Whether `summary` or `highlights` name a cloud AI provider.
    /// Such entries are left off What's New and out of the chat prompt
    /// on storefronts that offer no cloud backend (App Review,
    /// Guideline 5).
    public let namesCloudProvider: Bool

    public var id: String { version }

    public init(version: String, summary: String, highlights: [String], namesCloudProvider: Bool = false) {
        self.version = version
        self.summary = summary
        self.highlights = highlights
        self.namesCloudProvider = namesCloudProvider
    }
}

// MARK: - ReleaseNotes

/// The canonical, newest-first list of KozBon releases since major
/// version 3.0.
///
/// Curated from the actual git commit history between each
/// "Bump version to …" commit; bullets focus on user-visible
/// changes (new tabs, new features, fixes the user would notice)
/// and skip refactors / tooling / CI.
///
/// Update by prepending a new entry on each release, and add its
/// `summary` to `Localizable.xcstrings` in all eight locales —
/// `scripts/validate-localizations.py` fails CI on any summary
/// missing from the catalog. Older entries are immutable historical
/// record; rewording a summary means re-keying its translations too. Consumed by ``WhatsNewView``
/// (the Settings → About page) and by the chat assistant's
/// prompt builder (so "what's new?" questions answer from real
/// data instead of hallucinated version history).
public enum ReleaseNotes {

    /// The releases to show on What's New and in the chat prompt: all
    /// of them, minus any naming a cloud AI provider when the
    /// storefront offers none.
    public static func displayed(offeringCloudProviders: Bool) -> [ReleaseNote] {
        offeringCloudProviders ? all : all.filter { !$0.namesCloudProvider }
    }

    /// Newest-first releases since 3.0.
    public static let all: [ReleaseNote] = [
        ReleaseNote(
            version: "4.12.1",
            // swiftlint:disable:next line_length
            summary: "When Chat shows an error with a button that opens a provider's billing or status page, the button now shows the same arrow as other links that open outside the app.\n\nOn Mac, the tooltips for the port and domain fields on the Broadcast form now show their hints as plain text.",
            highlights: [
                // swiftlint:disable:next line_length
                "Buttons on Chat's error banner that open a provider's billing or status page show the external-link arrow used by the Open Shortcuts, KozBon on GitHub, and Get an API key rows, so it's clear they leave the app.",
                // swiftlint:disable:next line_length
                "On Mac, hovering the Broadcast form's port and domain fields shows their hints as plain text; the domain hint previously carried Markdown styling that tooltips can't show."
            ]
        ),
        ReleaseNote(
            version: "4.12.0",
            // swiftlint:disable:next line_length
            summary: "The Insights button on service and library pages is now called Learn more, and it animates into view the first time you open a page. Its explanation of a nearby service now also covers the device behind it, such as what kind of device it is and its addresses, and what its TXT records say.\n\nKozBon also turns on Memory Tagging, which catches memory errors on the newest iPhone, iPad, and Mac models.",
            highlights: [
                // swiftlint:disable:next line_length
                "The Insights button on service and library pages is now Learn more. The first time a page appears, the title slides open and a gradient sweeps across it; with Reduce Motion it shows the full label without animation. The explanation sheet's title matches the button.",
                // swiftlint:disable:next line_length
                "Learn more on a nearby service explains the device too: what kind of device it is (its exact model when KozBon can identify one), its name, host name, and addresses, and what each of its TXT records says about it.",
                "Opening Learn more, or the Enable Apple Intelligence and Sign in prompts it can show, plays a haptic.",
                // swiftlint:disable:next line_length
                "KozBon turns on Memory Tagging (checked allocations), which stops memory-safety errors at runtime on A19, M5, and later chips."
            ]
        ),
        ReleaseNote(
            version: "4.11.0",
            // swiftlint:disable:next line_length
            summary: "Chat has a Stop button, so you can end a reply while it's still being written. Shortcuts that point at a specific service find it again after KozBon restarts, and stopping a broadcast no longer gets stuck.\n\nLinks that open outside the app share one arrow, which points the right way in Arabic and Hebrew. KozBon also now runs with Apple's strengthened memory protections.",
            highlights: [
                // swiftlint:disable:next line_length
                "Chat has a Stop button in place of Send while a reply is being written. Tapping it ends the reply, keeps what was written so far, and frees the compose bar. Leaving the Chat screen also stops a reply in progress.",
                // swiftlint:disable:next line_length
                "Siri and Shortcuts actions saved with a specific service, such as Open in KozBon or Is Device Online, find that service again after KozBon relaunches, by running a fresh scan when it isn't already known.",
                // swiftlint:disable:next line_length
                "Stopping a broadcast no longer hangs when the network never confirms it. Publishing again or stopping cleanly ends any earlier attempt, with a short timeout as a backstop.",
                // swiftlint:disable:next line_length
                "Rows that open something outside the app (Open Shortcuts, KozBon on GitHub, Get an API key) share one trailing arrow that mirrors correctly in Arabic and Hebrew.",
                // swiftlint:disable:next line_length
                "KozBon is built with Apple's Enhanced Security settings and hardened-process entitlements, which add memory-safety protections at runtime."
            ]
        ),
        ReleaseNote(
            version: "4.10.0",
            // swiftlint:disable:next line_length
            summary: "When you're offline, the cloud AI assistants pause and say so, then pick up again as soon as you're back online. Apple Intelligence and network scanning keep working without the internet.\n\nChat now scrolls each message you send into view and hides the keyboard, and its What's new suggestion covers every 4.x release. KozBon is now open source under the MIT License, with a link to its GitHub repository in Settings.",
            highlights: [
                // swiftlint:disable:next line_length
                "When the device is offline, the cloud AI assistants pause in Chat, Insights, and Settings and say there's no internet connection, then resume on their own once it's back. Apple Intelligence and Bonjour scanning are never blocked.",
                // swiftlint:disable:next line_length
                "Cloud AI models now get the network context they need on every turn, including after a failed request, so answers about your devices stay accurate.",
                // swiftlint:disable:next line_length
                "Chat scrolls each sent message, typed or a tapped suggestion, into view just above the compose bar, keeps the scanning row and reply in view, and dismisses the keyboard after you send.",
                // swiftlint:disable:next line_length
                "Chat's \"What's new in this version?\" suggestion is now \"What's new\", and the answer covers every 4.x and 3.x release, one paragraph per major version with the Basic detail level.",
                "KozBon is open source under the MIT License. Settings, About has a KozBon on GitHub row that opens the repository."
            ]
        ),
        ReleaseNote(
            version: "4.9.2",
            // swiftlint:disable:next line_length
            summary: "KozBon is ready for iPhone Duo. On its inner display, the sidebar and detail pane open side by side, and Settings, Chat, and detail pages keep a readable width.\n\nOn the China mainland App Store, the assistant now uses Apple Intelligence only.",
            highlights: [
                // swiftlint:disable:next line_length
                "Built with the iOS 27.1 SDK for iPhone Duo. On the inner display, the sidebar and detail pane open side by side, and Settings, Chat, and detail pages keep a readable width.",
                // swiftlint:disable:next line_length
                "On the China mainland App Store, the assistant runs only on Apple Intelligence, and anyone who had a cloud AI selected there is switched back to it."
            ]
        ),
        ReleaseNote(
            version: "4.9.1",
            // swiftlint:disable:next line_length
            summary: "Siri can do much more with KozBon: find a kind of device, check whether one is online, explain a service type, and start or stop broadcasting, all in your language. A new Using Siri with KozBon section in Settings suggests phrases to try, with a page of ideas for Shortcuts automations.\n\nOn service and library details, the Insights button now moves into the navigation bar as you scroll, so it stays in reach.",
            highlights: [
                // swiftlint:disable:next line_length
                "Siri and Shortcuts gain new actions: Find Services (\"Find printers with KozBon\"), Check If Device Is Online, Open Service in KozBon, Explain a Service Type (read aloud from the AI selected in Settings), and Broadcast a Service and Stop Broadcasting.",
                // swiftlint:disable:next line_length
                "Siri now answers in your language, counts devices rather than services (an Apple TV is one device, not three), and says when you're not on Wi-Fi or Ethernet. It also accepts \"Koz Bon\", \"Kos Bon\", and \"Cause Bon\" for the app's name.",
                // swiftlint:disable:next line_length
                "A Using Siri with KozBon section at the top of Settings on iPhone, iPad, and Vision Pro has an \"Ask Siri\" row that cycles through phrases in Apple Intelligence colours. The same row sits at the top of Discover.",
                // swiftlint:disable:next line_length
                "A Using KozBon with Shortcuts page suggests automations to build, like a morning scan or an alert when a device goes offline, and links to the Shortcuts app.",
                // swiftlint:disable:next line_length
                "Chat has a \"How do I use Siri and Shortcuts with KozBon?\" suggestion, and answers from KozBon's real list of Siri actions.",
                // swiftlint:disable:next line_length
                "On service and library detail pages, the Insights button moves into the navigation bar once its capsule scrolls out of view, next to the service badge.",
                "\"Generating explanation…\" in the Insights sheet now shows in a shimmering glass capsule, like the chat's scanning row.",
                // swiftlint:disable:next line_length
                "The ambient background drifts smoothly again instead of sitting still and jumping about once a minute, and holds its frame while paused rather than snapping on resume."
            ]
        ),
        ReleaseNote(
            version: "4.9",
            // swiftlint:disable:next line_length
            summary: "KozBon has a new icon: a blue dot sending out ripples, like a scan sweeping the network around it. On Apple Vision Pro, the ripples float in front of a white background.\n\nService and library details now have an Insights button that asks your chosen AI to explain the service, and TXT records come with a note on what they're for. In Settings, each signed-in cloud AI now shows a single Sign out button.",
            highlights: [
                // swiftlint:disable:next line_length
                "KozBon has a new app icon on every platform: a blue dot with broken ripples that fade as they sweep up and to the right, like a scan of the network around it.",
                "On Apple Vision Pro, the dot and ripples sit on the icon's front layer, so they float in front of the white background.",
                // swiftlint:disable:next line_length
                "Discovered-service and library detail pages have an Insights button under the header that asks the selected AI to explain the service. It takes on that AI's colours, and offers sign-in or Apple Intelligence setup when the AI isn't ready.",
                // swiftlint:disable:next line_length
                "A note under a service's TXT records explains what they are: key-value details like model name, firmware version, and supported features.",
                // swiftlint:disable:next line_length
                "In Settings, a signed-in cloud AI's row shows a single glass Sign out button instead of a \"Signed in\" label, and the model picker no longer repeats the model's identifier underneath."
            ]
        ),
        ReleaseNote(
            version: "4.8",
            // swiftlint:disable:next line_length
            summary: "OpenAI GPT joins Apple Intelligence, Anthropic Claude, and Google Gemini as an AI option. Add your own OpenAI API key in Settings, and the GPT model picker loads the models your key can use. OpenAI bills API usage separately from a ChatGPT subscription. OpenAI GPT isn't offered on the China mainland App Store.\n\nThe Chat tab now takes on the colours of the AI you've selected. On devices without Apple Intelligence, it also appears whenever any cloud provider has a key, not just Claude.",
            highlights: [
                // swiftlint:disable:next line_length
                "OpenAI GPT joins Apple Intelligence, Anthropic Claude, and Google Gemini as an AI backend — add your own OpenAI API key in Settings → Assistant. OpenAI bills API usage separately from any ChatGPT subscription.",
                // swiftlint:disable:next line_length
                "The GPT model picker loads the models your OpenAI key can use, so new models show up without an app update. Offline, it falls back to a built-in list.",
                // swiftlint:disable:next line_length
                "Requests to OpenAI are sent with storage turned off, so OpenAI doesn't keep a copy of your conversation — KozBon replays the conversation itself on each turn.",
                // swiftlint:disable:next line_length
                "The Chat tab's ambient background now takes on the colours of the selected AI — Apple Intelligence's glow, Claude's warm orange, Gemini's blue and violet, or OpenAI's greens — matching the send button and message bubbles.",
                // swiftlint:disable:next line_length
                "On devices without Apple Intelligence, the Chat tab now appears whenever any cloud provider has a key. Previously only a Claude key counted, which hid the tab from Gemini users.",
                // swiftlint:disable:next line_length
                "OpenAI GPT isn't offered on the China mainland App Store, where App Review requires ChatGPT-associated features to be turned off. Anyone there who had it selected is switched back to Apple Intelligence."
            ],
            namesCloudProvider: true
        ),
        ReleaseNote(
            version: "4.7",
            // swiftlint:disable:next line_length
            summary: "Google Gemini joins Apple Intelligence and Anthropic Claude as an AI option, and the Claude and Gemini model pickers now load each provider's latest models. GitHub Models is gone now that GitHub has retired the service — if you used it, KozBon switches you back to Apple Intelligence.\n\nKozBon also gets a fresh look: an ambient background on every tab (with a switch to turn it off), landscape and wide layouts on iPhone, and a Nearby list organized into sections by device or service type. Siri and Shortcuts can now scan and list services, and KozBon now requires iOS, iPadOS, macOS, or visionOS 26.",
            highlights: [
                // swiftlint:disable:next line_length
                "Google Gemini joins Apple Intelligence and Anthropic Claude as an AI backend — add your own Google AI Studio key in Settings → Assistant. Each cloud provider remembers its own model choice, so switching back and forth keeps both.",
                // swiftlint:disable:next line_length
                "The Claude and Gemini model pickers now load each provider's current model list with your key, so new models show up without an app update. Offline, they fall back to a built-in list.",
                // swiftlint:disable:next line_length
                "GitHub Models is gone — GitHub retired the service on July 30. If you were using it, KozBon switches you back to Apple Intelligence, and Settings offers to delete the saved GitHub token.",
                // swiftlint:disable:next line_length
                "The Nearby list is now organized into sections — one per device by default, or one per service type with a short description of the type when you sort by service name.",
                // swiftlint:disable:next line_length
                "Every tab now sits on an ambient background — a slow colour wash that drifts like water, tinted differently per tab, and carried through to the detail pages you open from each one.",
                // swiftlint:disable:next line_length
                "New Ambient Background switch in Settings → Display turns the wash off and restores the plain system styling. It also steps aside automatically for Increase Contrast, Reduce Transparency, and Smart Invert, and holds still under Reduce Motion or Low Power Mode.",
                // swiftlint:disable:next line_length
                "iPhone now supports landscape and wide layouts, including the iPhone Duo's inner display, where the sidebar and detail pane open side by side. Settings, Chat, and detail pages keep a readable width, and the service badge names the host too — \"AirPlay – Living Room\".",
                // swiftlint:disable:next line_length
                "Siri and the Shortcuts app now offer KozBon's scan and list-services shortcuts, localized in all eight languages. Permission prompts are now translated into Arabic and Hebrew as well.",
                // swiftlint:disable:next line_length
                "Long-press any highlight on this page for an AI explanation of what it means for you, or ask the chat assistant \"what's new?\" to get answers drawn from these notes.",
                // swiftlint:disable:next line_length
                "Every AI Insights long-press now has a matching VoiceOver action, and the Broadcast forms move VoiceOver focus to the first error when a submit fails.",
                // swiftlint:disable:next line_length
                "Chat suggestions are now iMessage-style blue capsules with a send arrow, so they read as prompts you can send rather than links. On iOS 27 the Chat tab keeps its own spot at the end of the tab bar.",
                "The Preferences tab is now called Settings.",
                "KozBon now requires iOS 26, iPadOS 26, macOS 26, or visionOS 26."
            ],
            namesCloudProvider: true
        ),
        ReleaseNote(
            version: "4.6",
            // swiftlint:disable:next line_length
            summary: "A maintenance release for Xcode 27 and iOS 26. The chat tab badge and brand icons render correctly again, a broadcast list animation glitch is fixed, and brand names stay in English in every language.",
            highlights: [
                // Release-note prose is data, not code — breaking a
                // sentence across a `+` to satisfy the column limit
                // hurts the thing being read here.
                // swiftlint:disable:next line_length
                "Internal polish and Xcode 27 / iOS 26 compatibility — the assistant tab badge and brand icons render correctly on the new SDK.",
                // swiftlint:disable:next line_length
                "Reliability improvements across the chat surface, including a swipe-delete animation fix in the broadcast TXT-record list.",
                "Brand names (Apple Intelligence, Claude, GitHub) now reliably stay in English across every locale."
            ],
            namesCloudProvider: true
        ),
        ReleaseNote(
            version: "4.5",
            // swiftlint:disable:next line_length
            summary: "Better layouts on larger screens, with wider sidebars on Mac and tighter layouts on iPad and Mac. The Chat tab now shows a badge when a reply arrives while you're scrolled away, and this What's New page arrives in Preferences → About.",
            highlights: [
                // swiftlint:disable:next line_length
                "Chat tab now shows a red badge in compact / portrait windows when an assistant reply lands while you're scrolled away from the bottom. The badge clears the moment you scroll back to the latest message.",
                "Wider Discover and Library sidebars on macOS so hostnames and service-type identifiers fit on one line.",
                "Tighter wide-window tab bar and detail layouts on iPad and macOS.",
                "New What's New page in Preferences → About lists every release since 3.0.",
                "About section trimmed to just the marketing version — the redundant build-number row is gone."
            ]
        ),
        ReleaseNote(
            version: "4.3",
            // swiftlint:disable:next line_length
            summary: "GitHub Models joins Anthropic Claude as a second opt-in cloud assistant. You can also choose which Claude model to use, and each cloud provider gets its own sign-in page with a link to your API key console.",
            highlights: [
                "New GitHub Models cloud backend (OpenAI GPT-4o via GitHub) joins Anthropic Claude as an opt-in cloud assistant.",
                "Claude model picker in Preferences — choose which Claude variant to use.",
                "Brand-tinted in-app sign-in pages for each cloud provider with native link rows to your API key console."
            ],
            namesCloudProvider: true
        ),
        ReleaseNote(
            version: "4.1",
            // swiftlint:disable:next line_length
            summary: "Chat now runs a fresh network scan when you ask what's on your network, and the first answer streams faster thanks to a warmed-up session. The chat tab also gets accessibility polish.",
            highlights: [
                "Chat automatically runs a fresh Bonjour scan when you ask about live network state.",
                "Chat session pre-warmed at launch so the first prompt streams without a cold-start lag.",
                "Hover effects, Dynamic Type cap, and busy-state hints across the chat tab for accessibility polish.",
                "BonjourChatView split into focused files for faster compile and easier review."
            ]
        ),
        ReleaseNote(
            version: "4.0",
            // swiftlint:disable:next line_length
            summary: "Introducing the AI Chat tab: ask the on-device Apple Intelligence assistant about Bonjour services and the app, with a response-length setting that applies to every AI feature. Also new: service filters, animated sorting, and a shortcut to Settings when Apple Intelligence is turned off.",
            highlights: [
                "Brand-new AI Chat tab — ask the on-device Apple Intelligence assistant about Bonjour services and the app.",
                "Response-length preference (brief / standard / detailed) carries through every AI surface.",
                "Chat remembers the conversation while the app is running.",
                "New service filters, animated list transitions when sorting, and context-aware AI prompts.",
                // swiftlint:disable:next line_length
                "Settings deep-link surfaces when Apple Intelligence is disabled or unavailable so you can flip it on without leaving KozBon."
            ]
        ),
        ReleaseNote(
            version: "3.9",
            summary: "Accessibility improvements across the app, with clearer VoiceOver labels, hints, and traits on every screen.",
            highlights: [
                "Accessibility updates across the app — VoiceOver labels, hints, and traits tightened on every screen."
            ]
        ),
        ReleaseNote(
            version: "3.8",
            // swiftlint:disable:next line_length
            summary: "Adds a Smart Home filter and the Thread and Matter service types, along with a full accessibility pass covering VoiceOver, Dynamic Type, and Reduce Motion. AI explanations also get richer formatting.",
            highlights: [
                "New Smart Home filter, plus Thread and Matter service types in the library.",
                "Comprehensive accessibility audit — VoiceOver, Dynamic Type, Reduce Motion across every surface.",
                "Markdown rendering rewrite for richer AI explanations."
            ]
        ),
        ReleaseNote(
            version: "3.7",
            // swiftlint:disable:next line_length
            summary: "Introducing the Preferences tab, which gathers display, AI, and reset options in one place. Also new: a sort menu, menus for copying IP addresses, an AI detail level setting, haptics when you choose a service type to broadcast, and a loading spinner during the first scan.",
            highlights: [
                "Brand-new Preferences tab pulling display, AI, and reset options into one place.",
                "Sort order menu and IP-address context menus on service detail rows.",
                "Service-type expertise level setting for adjusting AI explanations.",
                "Haptic feedback when selecting a service type to broadcast.",
                "Loading spinner during initial scan; macOS sheet sizing fixed."
            ]
        ),
        ReleaseNote(
            version: "3.6",
            // swiftlint:disable:next line_length
            summary: "Long-press any service on Discover or in the library for an on-device AI explanation, or to copy its details. The Mac app also gets its own native icon.",
            highlights: [
                "On-device AI explanations for any service in the library and on Discover via long-press.",
                "macOS-native app icon for the menu bar and Dock.",
                "Long-press context menus throughout for copying service details."
            ]
        ),
        ReleaseNote(
            version: "3.5",
            summary: "Toolbar fixes for visionOS and macOS, plus smoother navigation in detail views on every platform.",
            highlights: [
                "visionOS and macOS toolbar styling fixes.",
                "Detail view navigation polish across platforms."
            ]
        ),
        ReleaseNote(
            version: "3.4",
            // swiftlint:disable:next line_length
            summary: "The Done button on forms now stays disabled until your input is valid, toolbar icons are simpler, and the app gets a round of under-the-hood cleanup.",
            highlights: [
                "Done button on forms now stays disabled until inputs validate.",
                "Toolbar icons simplified to plain SF Symbols without circle fills.",
                "Removed singletons from the scanner and publish manager for cleaner internals.",
                "Trimmed unused assets from the catalog."
            ]
        ),
        ReleaseNote(
            version: "3.3",
            // swiftlint:disable:next line_length
            summary: "Consistent SF Symbols icons throughout the app, better sorting in the nearby services list, and tab bar fixes on macOS.",
            highlights: [
                "Centralized iconography across the app using SF Symbols.",
                "Improved sorting on the nearby services list.",
                "macOS top tab bar fixes and tab icon polish.",
                "Removed legacy Bluetooth references."
            ]
        ),
        ReleaseNote(
            version: "3.2",
            // swiftlint:disable:next line_length
            summary: "KozBon now speaks English, Spanish, French, German, Japanese, and Simplified Chinese, with right-to-left support for Arabic and Hebrew following soon after.",
            highlights: [
                "Six-language localization — English, Spanish, French, German, Japanese, Simplified Chinese.",
                "Right-to-left support for Arabic and Hebrew added in a follow-up."
            ]
        ),
        ReleaseNote(
            version: "3.1",
            summary: "You can now edit the TXT records of services you publish, plus polish ahead of the App Store release.",
            highlights: [
                "TXT record editing on published services.",
                "Project polish for App Store Connect submission."
            ]
        ),
        ReleaseNote(
            version: "3.0",
            // swiftlint:disable:next line_length
            summary: "The foundation of KozBon: discover Bonjour services on iPhone, iPad, Mac, and Apple Vision Pro, broadcast your own services, and build a custom service type library with editable TXT records. Scanning runs continuously in the background, so the list stays live.",
            highlights: [
                "Bonjour service discovery across iPhone, iPad, macOS, and visionOS.",
                "Custom service type library with editable TXT records.",
                "Service publishing — broadcast your own services from this device.",
                "Background continuous scan with live service refresh."
            ]
        )
    ]
}
