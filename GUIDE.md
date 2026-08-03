# GroceryGuard — Beginner's Guide

A plain-language walkthrough of this project for someone new to iOS / Xcode / Swift. It explains what Xcode is, how files get created, and what **every file** in the app does and **why it exists**.

If you just want to run the app, see [`README.md`](README.md). This document is the "explain it to me like I'm new" version.

---

## 1. The big picture: what is this?

**GroceryGuard is a native iOS app.** "Native" means it's a real app that runs *on the iPhone itself* — like Instagram or Notes — not a website and not something that runs on a server. You write it in a language called **Swift**, using Apple's UI toolkit **SwiftUI**, inside Apple's app called **Xcode**.

Three names you'll see constantly:

| Term | What it is | Everyday analogy |
|------|-----------|------------------|
| **Swift** | the programming language | the words you write |
| **SwiftUI** | Apple's toolkit for building screens | pre-made LEGO bricks for UI |
| **SwiftData** | Apple's tool for saving data on the phone | a filing cabinet inside the app |
| **Xcode** | the program you build the app in | Microsoft Word, but for apps |

---

## 2. What is Xcode, and how is a project laid out?

**Xcode** is the workshop. You open one **project** (the `.xcodeproj`) and it shows:

- **Left panel (Project Navigator):** the list of files (your folders like `Models`, `Views`).
- **Middle (Editor):** the file you're currently editing.
- **Bottom (Console):** messages/logs while the app runs.
- **Top bar:** the ▶ Run button, the ■ Stop button, and the device/simulator picker.

A **simulator** is a fake iPhone on your Mac screen for testing. A **device** is your real iPhone plugged in.

### The folders you see aren't always real folders

In Xcode, the yellow "folders" in the left panel are called **groups**. They're mostly just for organizing the file list. What actually matters is that every code file is a **member of the target** (the app being built). More on that next.

---

## 3. How do you create a new file in Xcode?

This is the normal way (do this inside Xcode, and it handles everything for you):

1. In the left panel, **right-click** the group where the file should go (e.g. `Views`).
2. Choose **New File from Template…** (or menu **File → New → File…**, or press **⌘N**).
3. Pick a template:
   - **SwiftUI View** → for a screen or a piece of UI (this gives you a `struct … : View` starter).
   - **Swift File** → for plain code like a data model.
4. Click **Next**, type a name (e.g. `SettingsView`), and — **important** — make sure the checkbox for the **GroceryGuard target** is ticked.
5. Click **Create**.

That last checkbox is the key: it tells Xcode "compile this file as part of the app." Behind the scenes Xcode records that in a bookkeeping file called `project.pbxproj` (explained in section 5). **When you create files through Xcode, you never touch that file by hand** — Xcode edits it for you.

> Note: In this project, some files were created from the command line (outside Xcode), so `project.pbxproj` had to be edited manually to register them. If you always use "New File" inside Xcode, you won't have to think about it.

---

## 4. The app's files, one by one

All app code lives in `GroceryGuard/GroceryGuard/`. Here's what each file is and why it's there.

### The starting point

**`GroceryGuardApp.swift`** — the **front door** of the app. The `@main` keyword marks it as where the app begins. It creates the window and sets up the "filing cabinet" (`modelContainer`) that tells SwiftData which kinds of data to store (`Expense` and `Budget`).

**`ContentView.swift`** — the **main screen frame**. It builds the **tab bar** at the bottom with three tabs — Dashboard, Add, History — and decides which screen each tab shows. It also forces the dark theme.

### Models — the shape of your data (`Models/`)

A **model** describes *what a thing is made of*. Think of it as a form with blank fields.

**`Expense.swift`** — one purchase. Fields: item name, price, category, date, and whether it was scanned. The `@Model` keyword means "SwiftData, please be able to save these to the phone."

**`Budget.swift`** — the weekly spending limit. Fields: the amount and the week's start date. Also `@Model` (saved to the phone).

**`Category.swift`** — the fixed list of categories (Fruits, Vegetables, Meat, …). This one is an `enum` (a fixed set of choices), not saved data — it's just the list the dropdown picks from.

### Theme — the look (`Theme/`)

**`Theme.swift`** — the app's **style guide**. It defines the neon colors (`AppColors.neonCyan`, etc.) and reusable visual effects like `.neonCard()` (the rounded glowing box) and `.glowText()`. Every screen pulls its colors from here, so the app looks consistent and you can restyle in one place.

### Components — reusable UI pieces (`Components/`)

**`ProgressRing.swift`** — the big glowing **circle on the dashboard** that shows how much budget is left. It's separated out as its own reusable piece so any screen could use it.

### Views — the actual screens (`Views/`)

A **View** is one screen (or part of a screen). SwiftUI is "declarative": you *describe* what the screen should look like for the current data, and it redraws itself when the data changes.

**`DashboardView.swift`** — the **home screen**. Shows the progress ring, daily/weekly/spent numbers, and recent expenses. It reads all expenses and budgets from the filing cabinet with `@Query` and calculates the totals. It also has the **⚙ gear button** that opens Settings.

**`AddExpenseView.swift`** — the **"Add" form**. Type an item name, pick a category, enter a price and date, tap **Save**. Saving inserts a new `Expense` into SwiftData (`modelContext.insert`).

**`HistoryView.swift`** — the **list of all past expenses**, newest first, with **swipe-to-delete**.

**`SettingsView.swift`** — the **budget editor** (opened from the gear). Lets you change your weekly budget; it saves to the one `Budget` record. *(This is one of the files created during this project — see section 6.)*

### Supporting files (not code you write daily)

**`Info.plist`** — the app's **ID card / settings**. Holds things like the display name, allowed screen orientations, and the camera-permission message. iOS reads this to know how to treat the app.

**`Assets.xcassets`** — the **image/asset library**. Inside it, `AppIcon.appiconset` holds the app icon (the neon € picture) that appears on the home screen.

---

## 5. The "plumbing" files (easy to ignore, good to understand)

These live inside `GroceryGuard.xcodeproj/` and make the build work.

**`project.pbxproj`** — the project's **master checklist**. It lists every file, whether it's part of the app, and all the build settings (app name, bundle identifier `com.groceryguard.app`, minimum iOS version, signing team). Xcode normally maintains this automatically. It's the file that had to be edited by hand when files were added outside Xcode.

**`GroceryGuard.xcscheme`** (a *scheme*) — the **"how to run" recipe**. It says which app to launch and with what settings. In this project it sets one environment variable, `OS_ACTIVITY_MODE=disable`, which **silences the noisy `CoreData:` log spam** in the console (those logs were harmless but scary).

**`xcuserdata/`** — your personal Xcode state (window positions, etc.). It's *not* shared — that's why it's excluded from Git.

---

## 6. What was created/changed while building this app — and why

This is the "what did we actually do" log.

### Bug fixes (so it would build and install)

- **Fixed a typo in `AddExpenseView.swift`** that stopped the app from compiling (a text-formatting trick that only works inside SwiftUI `Text` was used on a plain string).
- **Turned on `GENERATE_INFOPLIST_FILE` in `project.pbxproj`.** Without it, the built app had no identity ("Missing bundle ID") and the simulator refused to install it.
- **Made price input locale-aware** (`Decimal(string:locale:)`) so a German-style `1,50` isn't silently read as `1`.

### New features

- **`SettingsView.swift` (new file)** + a gear button on the dashboard — so the weekly budget is **changeable** instead of hardcoded to €50. Registered in `project.pbxproj` so it compiles.
- **`Assets.xcassets/AppIcon.appiconset/` (new)** — a generated **neon € app icon** so the home-screen icon isn't blank.

### Quality-of-life

- **`GroceryGuard.xcscheme` (new)** — silences the console log spam.

### Repository documentation (the `.md` files at the top level)

Markdown (`.md`) files are just formatted text — notes for humans, not code the app uses.

| File | Why it exists |
|------|---------------|
| **`.gitignore`** | tells Git which files to *not* track (temporary files, personal Xcode state, `.claude`/`.opencode` tool folders). |
| **`README.md`** | the front page on GitHub: what the app is and how to run it. |
| **`AGENTS.md`** | instructions for AI assistants/contributors; was rewritten because it still described an old TypeScript project. |
| **`CLAUDE.md`** | notes specifically for Claude Code, including gotchas learned here. |
| **`PLAN.md`** | the roadmap (which phases are done, what's next: OCR scanning, notifications). |
| **`GUIDE.md`** | this file — the beginner explanation. |

---

## 7. Core concepts cheat-sheet

A few Swift/SwiftUI ideas that show up everywhere:

- **`struct SomeView: View { var body: some View { … } }`** — the standard shape of a screen. `body` is "what to draw."
- **`@State`** — a piece of memory *owned by one screen* (e.g. the text you're typing). When it changes, the screen redraws.
- **`@Query`** — "give me these records from the filing cabinet, and keep the screen updated when they change." Used for `Expense`/`Budget`.
- **`@Environment(\.modelContext)`** — a handle to the filing cabinet so you can `insert` (add) or `delete` records.
- **`$something`** — a two-way connection (a *binding*). `TextField("…", text: $itemName)` means "typing updates `itemName`, and changes to `itemName` update the field."
- **`Decimal`** — the correct type for money (whole cents, no rounding errors). Never use `Double` for prices.

---

## 8. Where to go next

- **Run it:** open the `.xcodeproj`, pick a simulator, press ▶. (Full steps in `README.md`.)
- **Put it on your iPhone:** the sideloading steps are in `README.md` — remember a free Apple ID re-signs every 7 days.
- **Add a feature:** the roadmap in `PLAN.md` lists what's planned (OCR receipt scanning, notifications).

Don't be afraid to break things in the simulator — nothing you do there can harm your Mac or phone. Press ■ Stop, fix, press ▶ Run again. That loop *is* app development.
