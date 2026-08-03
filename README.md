# GroceryGuard

A weekly supermarket **budget tracker** for iOS — track what you spend on groceries and stay under your weekly limit. Built with SwiftUI and SwiftData, with a neon / cyberpunk dark theme.

> Part of the `mafa-tracker` repository. The app lives in [`GroceryGuard/`](GroceryGuard/).

## Features

- **Dashboard** — a glowing progress ring shows how much of your weekly budget remains, plus daily budget and total spent.
- **Add expense** — item name, category, price, and date. Price input is locale-aware (accepts both `1.50` and `1,50`).
- **History** — all expenses, newest first, with swipe-to-delete.
- **Editable budget** — set your weekly budget in Settings (persisted, not hardcoded).
- **Local-first** — all data is stored on device via SwiftData. No account, no server, no cloud.

## Tech stack

- **SwiftUI** — UI
- **SwiftData** — local persistence (`Expense`, `Budget` models)
- **iOS 17+**, Swift 5

## Requirements

- macOS with **Xcode 16 or later**
- iOS 17+ device or simulator

## Build & run

1. Open `GroceryGuard/GroceryGuard.xcodeproj` in Xcode.
2. Pick a simulator (e.g. **iPhone 17**) from the destination selector in the top bar.
3. Press **▶ Run** (`Cmd+R`).

### Run on a physical iPhone (sideloading)

1. In the target's **Signing & Capabilities**, select your **Team** (a free Apple ID works).
2. On the iPhone: **Settings → Privacy & Security → Developer Mode → On**, then restart.
3. Select your device as the run destination and press **Run**.
4. First launch: trust the developer certificate under **Settings → General → VPN & Device Management**.

> With a free Apple ID the app is signed for **7 days**; re-run from Xcode to renew. An Apple Developer Program membership ($99/yr) extends this to a year and enables TestFlight.

## Project structure

```
GroceryGuard/GroceryGuard/
├─ GroceryGuardApp.swift      # app entry, SwiftData model container
├─ ContentView.swift          # tab bar (Dashboard / Add / History)
├─ Models/                    # Expense, Budget, Category
├─ Theme/                     # colors + neon view modifiers
├─ Components/                # ProgressRing
└─ Views/                     # Dashboard, AddExpense, History, Settings
```

## Roadmap

- [x] Scaffold + theme
- [x] Dashboard + editable budget
- [ ] OCR receipt scanning (auto expense entry from the camera)
- [ ] Notifications + polish

See [`PLAN.md`](PLAN.md) for details.
