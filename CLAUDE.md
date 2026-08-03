# CLAUDE.md

Instructions for Claude Code working in this repository.

**Read [`AGENTS.md`](AGENTS.md) first** — it is the source of truth for the project overview, structure, build/run commands, and code standards. This file adds Claude-specific notes and hard-won gotchas.

## TL;DR

GroceryGuard is a **native iOS app** (SwiftUI + SwiftData, iOS 17+) in `GroceryGuard/`. Data is **local only** — no backend, no iCloud sync (deliberate). Build to verify:

```sh
xcodebuild -project GroceryGuard/GroceryGuard.xcodeproj -scheme GroceryGuard \
  -destination 'platform=iOS Simulator,name=iPhone 17' clean build
```

## Gotchas (things that have bitten us here)

- **A native iOS app cannot be containerized / run on a server** (Docker, Kubernetes). It runs on the device. Distribution is via Xcode sideload or the App Store / TestFlight — not a homeserver.
- **`Info.plist`:** the target uses a custom `INFOPLIST_FILE` *and* `GENERATE_INFOPLIST_FILE = YES` so Xcode injects `CFBundleIdentifier` and merges it with the custom keys. Removing the generate flag reintroduces the "Missing bundle ID" install failure.
- **Money:** always parse with `Decimal(string:locale:)` and store as `Decimal`. Plain `Decimal(string:)` truncates comma decimals on German locales; floating point loses cents.
- **Text vs String interpolation:** `\(x, specifier:)` / `default:` only work inside SwiftUI `Text` (`LocalizedStringKey`). In a plain `String`, use `String(format:)`.
- **New source files** must be registered in `GroceryGuard.xcodeproj/project.pbxproj` (build file + file reference + group + Sources phase) or added through Xcode, or they won't compile.
- **Console noise:** the shared scheme sets `OS_ACTIVITY_MODE=disable` to mute benign `CoreData:` logging. Keep it.

## Git workflow

- Default branch is `main` (pushed to GitHub `patflynn89/mafa-tracker`).
- For fixes, branch off `main` and open a PR; reference the issue with `Closes #N`. Don't push directly to `main`.
- `.claude/` and `.opencode/` are gitignored.
