// swift-tools-version: 6.2

import PackageDescription

// MARK: - Shared Settings

let sharedSwiftSettings: [SwiftSetting] = [ .swiftLanguageMode(.v6) ]

// MARK: - Target Helpers

/// Creates a paired source + test target for a module at
/// `{name}/Sources` and `{name}/Tests`. Set `hasResources: true`
/// to ship `Sources/Resources/` via `.process`. Set
/// `hasTests: false` to skip emitting a test target — for
/// modules that have no tests yet (provider-specific shims that
/// are exercised entirely through their parent's integration
/// tests). The test target auto-inherits every entry in
/// `dependencies`; `additionalTestDependencies` is for modules
/// tests need but the source target doesn't.
func makeTargets(
    name: String,
    dependencies: [Target.Dependency] = [],
    hasResources: Bool = false,
    hasTests: Bool = true,
    additionalTestDependencies: [Target.Dependency] = []
) -> [Target] {
    var targets: [Target] = [
        .target(
            name: name,
            dependencies: dependencies,
            path: "\(name)/Sources",
            resources: hasResources ? [.process("Resources")] : nil,
            swiftSettings: sharedSwiftSettings
        )
    ]
    if hasTests {
        targets.append(
            .testTarget(
                name: "\(name)Tests",
                dependencies: [.byName(name: name)] + dependencies + additionalTestDependencies,
                path: "\(name)/Tests",
                swiftSettings: sharedSwiftSettings
            )
        )
    }
    return targets
}

// MARK: - Package

let package = Package(
    name: "KozBonPackages",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v26),
        .macOS(.v26),
        .tvOS(.v26),
        .watchOS(.v26),
        .visionOS(.v26)
    ],
    products: [
        .library(name: "BonjourCore", targets: ["BonjourCore"]),
        .library(name: "BonjourModels", targets: ["BonjourModels"]),
        .library(name: "BonjourScanning", targets: ["BonjourScanning"]),
        .library(name: "BonjourLocalization", targets: ["BonjourLocalization"]),
        .library(name: "BonjourAICore", targets: ["BonjourAICore"]),
        .library(name: "BonjourAIApple", targets: ["BonjourAIApple"]),
        .library(name: "BonjourAIAnthropic", targets: ["BonjourAIAnthropic"]),
        .library(name: "BonjourAIGemini", targets: ["BonjourAIGemini"]),
        .library(name: "BonjourAIOpenAI", targets: ["BonjourAIOpenAI"]),
        .library(name: "BonjourAI", targets: ["BonjourAI"]),
        .library(name: "BonjourStorage", targets: ["BonjourStorage"]),
        .library(name: "BonjourUI", targets: ["BonjourUI"]),
        .library(name: "BonjourAppIntents", targets: ["BonjourAppIntents"]),
        .library(name: "AppCore", targets: ["AppCore"]),
        .library(name: "LocalNetworkMonitor", targets: ["LocalNetworkMonitor"]),
        .library(name: "InternetConnectivity", targets: ["InternetConnectivity"])
    ],
    dependencies: [
        // Pinned to a revision because BasicSwiftUtilities has no tag
        // newer than 1.0.1 yet; switch back to `from:` once one ships.
        .package(
            url: "https://github.com/kelvinkosbab/Core.git",
            revision: "1328e27931206bf98e4dbf13dea8f5178a686103"
        )
    ],
    targets: makeTargets(
        name: "BonjourCore",
        dependencies: [.product(name: "Core", package: "Core")]
    )
    + makeTargets(
        name: "BonjourLocalization",
        hasResources: true
    )
    + makeTargets(
        name: "BonjourModels",
        dependencies: ["BonjourCore", "BonjourStorage", "BonjourLocalization"]
    )
    + makeTargets(
        name: "LocalNetworkMonitor",
        // Pulls in BasicSwiftUtilities directly (not through
        // BonjourCore — LocalNetworkMonitor is a low-level
        // module and shouldn't take a transitive dep on Bonjour
        // domain code) so it can use the `Logger` wrapper
        // shipped by Core.
        dependencies: [.product(name: "Core", package: "Core")]
    )
    + makeTargets(
        name: "InternetConnectivity",
        // Same low-level shape as LocalNetworkMonitor: Core for the
        // `Logger` wrapper and nothing from the Bonjour domain.
        dependencies: [.product(name: "Core", package: "Core")]
    )
    + makeTargets(
        name: "BonjourScanning",
        dependencies: ["BonjourCore", "BonjourModels", "LocalNetworkMonitor"]
    )
    + makeTargets(
        name: "BonjourAICore",
        dependencies: [
            "InternetConnectivity",
            "BonjourCore",
            "BonjourModels",
            "BonjourLocalization",
            "BonjourScanning",
            "BonjourStorage"
        ]
    )
    + makeTargets(
        name: "BonjourAIApple",
        dependencies: [
            "BonjourAICore",
            "BonjourCore",
            "BonjourModels",
            "BonjourLocalization",
            "BonjourScanning",
            "BonjourStorage"
        ]
    )
    + makeTargets(
        name: "BonjourAIAnthropic",
        dependencies: [
            "BonjourAICore",
            "InternetConnectivity",
            "BonjourCore",
            "BonjourModels",
            "BonjourLocalization",
            "BonjourScanning",
            "BonjourStorage"
        ],
        // Ships the official Anthropic brand mark in
        // `Media.xcassets/Claude.imageset/` plus the
        // `Image.anthropicClaude` accessor that wraps it —
        // colocated so the SwiftPM-generated `Bundle.module`
        // resolves correctly without exposing a separate
        // public bundle handle.
        hasResources: true
    )
    + makeTargets(
        name: "BonjourAIGemini",
        dependencies: [
            "BonjourAICore",
            "InternetConnectivity",
            "BonjourCore",
            "BonjourModels",
            "BonjourLocalization",
            "BonjourScanning",
            "BonjourStorage"
        ],
        // Ships Google's Gemini spark
        // (`Media.xcassets/Gemini.imageset/`) plus the
        // `Image.googleGemini` accessor — same colocation pattern
        // as BonjourAIAnthropic.
        hasResources: true
    )
    + makeTargets(
        name: "BonjourAIOpenAI",
        dependencies: [
            "BonjourAICore",
            "InternetConnectivity",
            "BonjourCore",
            "BonjourModels",
            "BonjourLocalization",
            "BonjourScanning",
            "BonjourStorage"
        ],
        hasResources: true
    )
    + makeTargets(
        name: "BonjourAI",
        // Umbrella: re-exports `BonjourAICore` and hosts the
        // cloud-aware routing factories that sit above the
        // Apple-, Anthropic-, Gemini-, and OpenAI-specific modules.
        dependencies: [
            "BonjourAICore",
            "BonjourAIApple",
            "BonjourAIAnthropic",
            "BonjourAIGemini",
            "BonjourAIOpenAI",
            "BonjourCore",
            "BonjourModels",
            "BonjourLocalization",
            "BonjourScanning",
            "BonjourStorage"
        ]
    )
    + makeTargets(
        name: "BonjourStorage",
        dependencies: ["BonjourCore"],
        // Ships the Core Data `.xcdatamodeld` for custom service
        // types. Tests that touch Core Data guard on
        // `MyCoreDataStack.isBundledModelAvailable` and skip
        // under `swift test` (which can't compile the model);
        // they assert under `xcodebuild test`.
        hasResources: true
    )
    + makeTargets(
        name: "BonjourUI",
        dependencies: [
            "BonjourCore",
            "BonjourModels",
            "BonjourScanning",
            "BonjourLocalization",
            "BonjourAI",
            "BonjourAIApple",
            "BonjourAIAnthropic",
            "BonjourAIGemini",
            "BonjourAIOpenAI",
            "BonjourStorage",
            "InternetConnectivity",
            .product(name: "CoreUI", package: "Core")
        ]
        // Brand marks moved to the per-provider modules
        // (`BonjourAIAnthropic` ships Claude; `BonjourAIGemini`
        // ships the Gemini spark). BonjourUI no longer ships any
        // resources of its own.
    )
    + makeTargets(
        name: "BonjourAppIntents",
        dependencies: [
            "BonjourAI",
            "BonjourCore",
            "BonjourModels",
            "BonjourScanning",
            "BonjourLocalization",
            "LocalNetworkMonitor",
            "InternetConnectivity"
        ]
    )
    + makeTargets(
        name: "AppCore",
        dependencies: [
            "BonjourCore",
            "BonjourModels",
            "BonjourScanning",
            "BonjourLocalization",
            "BonjourAI",
            "BonjourAIApple",
            "BonjourAIAnthropic",
            "BonjourAIGemini",
            "BonjourAIOpenAI",
            "BonjourStorage",
            "BonjourUI",
            "BonjourAppIntents",
            "InternetConnectivity",
            .product(name: "CoreUI", package: "Core")
        ]
    )
)
