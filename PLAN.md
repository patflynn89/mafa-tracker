# GroceryGuard — iOS Supermarket Budget Tracker

## Tech Stack
- SwiftUI (iOS 17+)
- SwiftData (local only, no cloud)
- VisionKit + AVFoundation (receipt OCR)
- Swift Charts (iOS 16+)
- MVVM architecture

## Features
1. Weekly budget (e.g., €50), auto-resets Monday
2. Manual expense entry (name, price, category, date)
3. Receipt OCR scanning (VisionKit) + confirmation sheet
4. Dashboard: ProgressRing, remaining €, daily avg, sparkline
5. History: list, filterable by week, editable
6. Notifications: daily reminder, 80% warning, overshoot alert

## Categories (fixed)
Fruits, Vegetables, Meat, Dairy, Bread, Drinks, Snacks, Other

## Cyberpunk UI
- Deep black background, neon cyan/hot pink/electric purple accents
- Monospace font (SF Mono), frosted glass cards with 1px neon border
- ProgressRing with neon glow
- Glitch/scanline overlays on cards

## Phases

### Phase 1 — Scaffold + Theme ✅ DONE
- [x] Xcode project with SwiftUI + SwiftData
- [x] Info.plist: NSCameraUsageDescription
- [x] Models: Expense (id, itemName, price, category, date, isScanned), Budget (id, weeklyAmount, weekStartDate)
- [x] Category enum (frozen: fruits, vegetables, meat, dairy, bread, drinks, snacks, other)
- [x] Theme.swift: colors, modifiers (neonCard, glowText, scanlineOverlay)
- [x] Component: ProgressRing
- [x] TabView: Dashboard, Add Expense (manual), History
- [x] Manual entry form: name field, category picker, price field (decimal), date picker, save → SwiftData

### Phase 2 — Dashboard & Visualization
- Weekly budget auto-reset each Monday
- ProgressRing: used/remaining with neon glow
- Daily budget: remaining / days left
- Last 5 expenses listed below ring

### Phase 3 — Receipt OCR Scanning
- VNRecognizeTextRequest on captured image
- Parse lines → [(itemName, price)] (number at line end = price)
- Confirmation sheet: tap to correct, batch import
- Auto-categorize by keyword (milk → dairy)

### Phase 4 — Notifications & Polish
- UNUserNotificationCenter reminders
- 80% budget warning
- Haptic feedback on scan/save/overshoot