# CopyWise

> **Package ID:** `com.example.copywise`  
> **Platform:** Android & Web (Flutter)  
> **Latest Release:** `v1.0.0` (source ready; APK build pending local Flutter SDK)  
> **Status:** In Progress (Core app implemented with clean `lib/src/` architecture)

---

## Description

**CopyWise** is an offline-first Android smart clipboard and reusable snippet manager built with Flutter. It solves the everyday friction of retyping repetitive emails, git commands, AI prompts, addresses, and status updates. Users can save snippets with `{{placeholder}}` variables, organize them into color-coded categories, pin favorites to the Home dashboard, search instantly across titles and content, and copy anything in a single tap. Every copy event is recorded in a local History log for fast re-copying, and a full JSON backup can be copied to the clipboard from Settings. All data stays strictly on-device via `shared_preferences` with no account, login, or cloud backend required.

---

## Outcome

- **User Impact:** Turns repetitive copy-paste tasks into one-tap actions with reusable `{{variable}}` templates.
- **Functional Deliverable:** Complete Flutter app with 5 screens (`Home`, `Library`, `Snippet Editor`, `History`, `Settings`), clean `Source-Code/lib/src/` modular structure, Material 3 light/dark/system themes, and offline local persistence.
- **Quality & Safety:** Includes unit tests (`test/snippet_model_test.dart`), widget smoke test (`test/widget_test.dart`), and `.gitignore` safeguards for local logs and `android/local.properties`.

---

## Technology Used

| Category | Technology / Tool |
|---|---|
| **Framework & Language** | Flutter, Dart |
| **UI & Design** | Material 3 (`material_ui`), Light / Dark / System theme support |
| **State Management** | `ChangeNotifier` (`CopyWiseController`) + `ListenableBuilder` |
| **Local Storage / DB** | `shared_preferences` (JSON serialization, offline-first) |
| **Clipboard Integration** | `flutter/services.dart` (`Clipboard`) |
| **Testing & Quality** | `flutter_test`, `flutter_lints`, `flutter analyze` |
| **Version Control** | Git, GitHub (two-commit progression workflow) |

---

## Key Features

- **Home Dashboard:** Displays snippet count, pinned count, total copy count, quick actions (`New snippet` and `Paste clipboard`), and pinned favorites.
- **Smart Library:** Instant search across titles, content, and categories, paired with horizontal category filter chips (`General`, `Email`, `Code`, `Social`, `Address`, `Prompts`).
- **Dynamic `{{placeholder}}` Templates:** Automatically detects variables like `{{name}}` or `{{topic}}` and opens a bottom sheet to fill them before copying.
- **Snippet Editor:** Create and edit snippets with live word/character counts, one-tap `Insert {{var}}` button, category chips, validation, and pin toggle.
- **Copy History:** Tracks up to 50 recent copy events with relative timestamps, one-tap re-copy, and history clearing.
- **Settings & Local Backup:** Switch between Auto / Light / Dark themes, export all snippets as JSON to clipboard, restore starter templates, and clear history.

---

## Project Structure

```text
.
├── Source-Code/
│   ├── android/                 # Android project (com.example.copywise)
│   ├── web/                     # Web manifest & index.html
│   ├── lib/
│   │   ├── main.dart            # Thin entry point
│   │   └── src/
│   │       ├── app.dart         # Root MaterialApp & bottom navigation shell
│   │       ├── models/          # Snippet, SnippetCategory, CopyHistoryEntry
│   │       ├── providers/       # CopyWiseController (ChangeNotifier)
│   │       ├── screens/         # Home, Library, Editor, History, Settings
│   │       ├── services/        # StorageService, ClipboardService, seed_data
│   │       ├── theme/           # Material 3 light & dark AppTheme
│   │       ├── utils/           # Formatters & validators
│   │       └── widgets/         # Reusable cards, chips, stats, sheets
│   ├── test/                    # Unit & widget tests
│   └── pubspec.yaml             # Flutter dependencies & metadata
├── apk/                         # Destination for compiled release APK / AAB
├── assets/screenshots/          # App screenshots
├── IMPLEMENTATION_PLAN.md       # Architecture & milestone plan
├── CHANGELOG.md                 # Two-commit progression history
└── README.md                    # Project documentation
```

---

## Getting Started (How to Run)

### Prerequisites
- Flutter SDK (latest stable)
- Android Studio / Android SDK & JDK 17 (for Android APK builds)
- Git

### Run Locally
```bash
# 1. Clone the repository
git clone https://github.com/vaishnav25bscit-source/copywise-app.git
cd copywise-app

# 2. Install Flutter dependencies
cd Source-Code
flutter pub get

# 3. Run unit & widget tests
flutter analyze
flutter test

# 4. Run on Chrome or Android device/emulator
flutter run -d chrome --web-port=8080
flutter run
```

### Build Release APK
```bash
cd Source-Code
flutter build apk --release
```
Copy the generated APK from `Source-Code/build/app/outputs/flutter-apk/app-release.apk` into `apk/copywise-1.0.0.apk`.

---

## Verification Status

| Check | Command | Status |
|---|---|---|
| Static Analysis | `flutter analyze` | Pending — Flutter SDK not installed on `PATH` in this workspace |
| Unit & Widget Tests | `flutter test` | Pending — Flutter SDK not installed on `PATH` in this workspace |
| Release APK Build | `flutter build apk --release` | Pending — Flutter & Android SDK required locally |

---

## Changelog

Every milestone is tracked using a two-commit progression workflow (`<feature commit>` + `docs(changelog)`).  
View the full history in [CHANGELOG.md](CHANGELOG.md).
