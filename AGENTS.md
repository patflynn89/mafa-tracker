# AGENTS.md

Guidance for AI agents and contributors working in this repository.

## Project

**GroceryGuard** — a weekly supermarket budget tracker for iOS. The app lives in [`GroceryGuard/`](GroceryGuard/); the roadmap is in [`PLAN.md`](PLAN.md).

- **Platform:** iOS 17+
- **UI:** SwiftUI
- **Persistence:** SwiftData (local only — no backend, no cloud sync). Models: `Expense`, `Budget`.
- **Language:** Swift 5
- **Theme:** neon / cyberpunk dark theme (cyan / purple / pink, monospaced fonts) — see `GroceryGuard/GroceryGuard/Theme/Theme.swift`.

### Structure

```
GroceryGuard/GroceryGuard/
├─ GroceryGuardApp.swift      # @main entry, SwiftData modelContainer
├─ ContentView.swift          # TabView: Dashboard / Add / History
├─ Models/                    # Expense, Budget, Category
├─ Theme/                     # AppColors + neon View modifiers
├─ Components/                # ProgressRing
└─ Views/                     # Dashboard, AddExpense, History, Settings
```

## Build, run & verify

Open `GroceryGuard/GroceryGuard.xcodeproj` in Xcode (16+), pick a simulator, press Run. From the command line:

```sh
# Build for a simulator
xcodebuild -project GroceryGuard/GroceryGuard.xcodeproj \
  -scheme GroceryGuard \
  -destination 'platform=iOS Simulator,name=iPhone 17' \
  clean build
```

**Verification:** a change is not done until it builds cleanly with the command above. There is no test suite yet; verify UI changes by running in the simulator.

## Code standards

- Idiomatic **SwiftUI + SwiftData**; prefer value types and small, composable views.
- Reuse the theme: `AppColors` and the `.neonCard()` / `.glowText()` view modifiers in `Theme/Theme.swift` — don't hardcode colors.
- Parse money with `Decimal(string:locale:)` (locale-aware) and store prices as `Decimal`, never `Double` / floating point.
- Match the surrounding style: monospaced fonts for numeric/label text, existing spacing and corner-radius conventions.
- Do not add unnecessary comments.
- When adding a source file, register it in `project.pbxproj` (build file, file reference, group, and Sources build phase) or add it via Xcode so it compiles.

## General

Always verify claims against the code. Be concise and precise. Prefer the smallest change that fully solves the task.
