# CopyWise — Implementation Plan

## Goal
Build **CopyWise**, an offline-first Android mobile app (Flutter) that lets users save, organize, search, pin, and one-tap copy reusable text snippets, clipboard templates, and quick notes — all stored locally on device with zero cloud dependency or login.

## Package & Structure
- **App Name:** CopyWise
- **Package ID:** `com.example.copywise`
- **Working Folder:** `Source-Code/`
- **Clean `src/` Layout:** All application code lives under `Source-Code/lib/src/` with `Source-Code/lib/main.dart` as the thin entry point.

```text
Source-Code/lib/
├── main.dart                       # App entry point
└── src/
    ├── app.dart                    # Root MaterialApp & bottom navigation shell
    ├── models/
    │   ├── snippet.dart            # Snippet data model & JSON serialization
    │   ├── snippet_category.dart   # Category enum / metadata (colors, icons, labels)
    │   └── copy_history_entry.dart # Recent copy event log model
    ├── services/
    │   ├── storage_service.dart    # SharedPreferences offline-first persistence
    │   ├── clipboard_service.dart  # System clipboard copy/paste wrapper
    │   └── seed_data.dart          # Starter snippets for first-run experience
    ├── providers/
    │   └── copywise_controller.dart # ChangeNotifier state management
    ├── theme/
    │   └── app_theme.dart          # Material 3 light & dark themes
    ├── utils/
    │   ├── formatters.dart         # Relative timestamps & character/word counts
    │   └── validators.dart         # Form input validation helpers
    ├── widgets/
    │   ├── snippet_card.dart       # Reusable snippet card with one-tap copy & pin
    │   ├── category_chip_bar.dart  # Horizontal category filter chips
    │   ├── empty_state.dart        # Consistent empty-state view
    │   ├── stat_tile.dart          # Dashboard summary metric card
    │   └── template_fill_sheet.dart # Fill {{placeholder}} variables before copying
    └── screens/
        ├── home_screen.dart        # Dashboard with pinned snippets & quick stats
        ├── library_screen.dart     # Searchable, filterable full snippet library
        ├── snippet_editor_screen.dart # Create / edit snippet with tag & placeholder support
        ├── history_screen.dart     # Recent copy activity log & quick re-copy
        └── settings_screen.dart    # Theme toggle, clear history, export JSON & about
```

## Screens & Bottom Navigation
1. **Home** (`Icons.home_outlined` / `Icons.home`) — Quick summary stats, pinned favorites, and fast actions to add a snippet or paste from clipboard.
2. **Library** (`Icons.collections_bookmark_outlined` / `Icons.collections_bookmark`) — Searchable, category-filterable list of all snippets with pin, edit, delete, and one-tap copy.
3. **History** (`Icons.history_outlined` / `Icons.history`) — Chronological log of copied items with timestamps and one-tap re-copy.
4. **Settings** (`Icons.settings_outlined` / `Icons.settings`) — Light/dark/system theme switch, copy history reset, JSON backup preview, and app info.

Modal route:
- **Snippet Editor** — Create or edit a snippet (title, content, category, pin flag, optional `{{variable}}` placeholders).

## Data Model & Local Persistence
- Stored locally using `shared_preferences` as JSON lists (100% offline-first).
- `Snippet`: `id`, `title`, `content`, `category`, `isPinned`, `copyCount`, `createdAt`, `updatedAt`.
- `CopyHistoryEntry`: `id`, `snippetId`, `title`, `content`, `copiedAt`.
- Theme preference persisted under `copywise_theme_mode`.

## Design & Theme
- Material 3 (`useMaterial3: true`) with an indigo-slate seed palette (`#3B5BDB`), rounded 20px cards, accessible contrast, and full Light / Dark / System mode support.

## Milestones
- **M1 — Project Setup & Branding:** Clean `gitignore`, `IMPLEMENTATION_PLAN.md`, rename `rainwater_calculator` to `copywise` across `pubspec.yaml`, Android, Web, and `Source-Code/README.md`.
- **M2 — Models & Utilities:** `Snippet`, `SnippetCategory`, `CopyHistoryEntry`, `formatters.dart`, `validators.dart`.
- **M3 — Services & State:** `StorageService`, `ClipboardService`, `seed_data.dart`, `CopyWiseController`.
- **M4 — Theme & Reusable Widgets:** `AppTheme`, `StatTile`, `CategoryChipBar`, `EmptyState`, `SnippetCard`, `TemplateFillSheet`.
- **M5 — App Screens & Navigation:** `HomeScreen`, `LibraryScreen`, `SnippetEditorScreen`, `HistoryScreen`, `SettingsScreen`, `CopyWiseApp`, `main.dart`.
- **M6 — Tests & Documentation:** Widget and unit tests (`test/`), complete `README.md`, cleanup of old `rainwater_calculator` placeholder files.

## Verification Plan
- `flutter analyze` — run locally once Flutter SDK is available on `PATH`.
- `flutter test` — run unit and widget tests locally.
- `flutter build apk --release` — generate release APK and copy to `apk/copywise-1.0.0.apk`.

## Environment Note
- `flutter`, `dart`, and `adb` are not installed on `PATH` in this workspace environment, so static analysis, tests, and APK compilation must be run on a machine with the Flutter & Android SDK installed.
