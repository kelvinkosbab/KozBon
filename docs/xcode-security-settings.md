# Xcode Security Settings

Deliberate exceptions to the Enhanced Security baseline in
[`.claude/rules/apple-build-security.md`](../.claude/rules/apple-build-security.md).

| Setting | Scope | Value | Reason | Revisit |
|---------|-------|-------|--------|---------|
| `ENABLE_POINTER_AUTHENTICATION` | `KozBon` target, all configurations | `NO` | `ENABLE_ENHANCED_SECURITY` makes the app `arm64e`, but project settings don't reach the `KozBonPackages` modules, and `PackageDescription` has no setting to opt them in. Device builds from Xcode then fail with "Unable to resolve module dependency: 'AppCore'". Builds from Xcode stay `arm64`; every other Enhanced Security protection stays on. | When SwiftPM can build package targets for `arm64e`, or by 2027-06 |

Shipped builds keep pointer authentication: `scripts/release/upload-testflight.sh`
passes `ENABLE_ENHANCED_SECURITY=YES ENABLE_POINTER_AUTHENTICATION=YES` on the
`xcodebuild` command line, which overrides the target setting and builds the app
and every package `arm64e`. An archive from Xcode's Product ▸ Archive menu gets
neither override and would ship `arm64`; use the script.
