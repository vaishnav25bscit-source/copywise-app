# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [f558505] - 2026-12-31 14:50:00 IST

- **Progression**: `454753e` --> `c1c8705` --> `f558505`
- **Old Commit Hash**: `454753e`
- **New Commit Hash**: `f558505`
- **Timestamp (IST)**: `2026-12-31 14:50:00 IST`
- **Commit Message**: `fix(lint): resolve all analyzer info warnings and ignore built APK/AAB binaries`

### Progression Summary
Resolved all 6 flutter analyze info warnings (unnecessary underscores and BuildContext mounted guard in AuthScreen).
Confirmed flutter analyze reports "No issues found!" and successfully compiled standalone release APK (49.7 MB) using Flutter 3.50.4 and Android SDK 36.0.0.
Copied the APK to dist/copywise-1.0.0.apk and apk/copywise-1.0.0.apk and added dist/*.apk, apk/*.apk, and *.aab to .gitignore.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [454753e] - 2026-12-31 14:26:00 IST

- **Progression**: `5e8e460` --> `956aa8a` --> `454753e`
- **Old Commit Hash**: `5e8e460`
- **New Commit Hash**: `454753e`
- **Timestamp (IST)**: `2026-12-31 14:26:00 IST`
- **Commit Message**: `feat(preview): add standalone offline CopyWise HTML app preview in dist/`

### Progression Summary
Added dist/copywise-app.html, a zero-dependency standalone interactive preview of CopyWise that opens directly in any desktop or Android browser without Flutter.
Includes all 5 bottom tabs, light/dark toggle, font-size slider, tappable glossary terms, MCQ/Scenario quiz with Review missed, comparison tables, 10 tagged examples, pre-submission checklist, citation formatter, JSON export, and disclaimer.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [5e8e460] - 2026-12-31 13:28:00 IST

- **Progression**: `200faaf` --> `d3d0b89` --> `5e8e460`
- **Old Commit Hash**: `200faaf`
- **New Commit Hash**: `5e8e460`
- **Timestamp (IST)**: `2026-12-31 13:28:00 IST`
- **Commit Message**: `ci(web): add GitHub Pages workflow for live CopyWise web link`

### Progression Summary
Added .github/workflows/deploy-web.yml to build Flutter web with --base-href /copywise-app/ and deploy automatically to GitHub Pages.
Provides a direct public URL to open CopyWise in any desktop or mobile browser.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [200faaf] - 2026-12-31 13:24:00 IST

- **Progression**: `28697b8` --> `b603797` --> `200faaf`
- **Old Commit Hash**: `28697b8`
- **New Commit Hash**: `200faaf`
- **Timestamp (IST)**: `2026-12-31 13:24:00 IST`
- **Commit Message**: `ci(android): add GitHub Actions workflow to build and publish CopyWise APK`

### Progression Summary
Added .github/workflows/build-apk.yml to automatically build dist/copywise-1.0.0.apk on GitHub's ubuntu-latest runner with Java 17 and Flutter stable.
Uploads the compiled APK as a downloadable workflow artifact and publishes it to the GitHub Releases page under tag v1.0.0-latest.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [28697b8] - 2026-12-31 13:03:00 IST

- **Progression**: `193a2c2` --> `cd9b499` --> `28697b8`
- **Old Commit Hash**: `193a2c2`
- **New Commit Hash**: `28697b8`
- **Timestamp (IST)**: `2026-12-31 13:03:00 IST`
- **Commit Message**: `chore(android): add adaptive icon, splash screen, minimal permissions, and release config`

### Progression Summary
Added Android adaptive launcher icon vector drawables (ic_launcher_background, ic_launcher_foreground, mipmap-anydpi-v26) and branded colors.xml.
Configured native launch splash screens (launch_background.xml & drawable-v21) using CopyWise's indigo brand palette and emblem.
Hardened AndroidManifest.xml with minimal permissions (removed INTERNET, disabled auto-backup and cleartext traffic) and enabled ProGuard/resource shrinking in build.gradle.kts.
Added dist/README.md documenting the standalone release APK build command (Flutter SDK is not installed on PATH in this environment).

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [193a2c2] - 2026-12-31 13:00:00 IST

- **Progression**: `d8ba135` --> `f6d23ba` --> `193a2c2`
- **Old Commit Hash**: `d8ba135`
- **New Commit Hash**: `193a2c2`
- **Timestamp (IST)**: `2026-12-31 13:00:00 IST`
- **Commit Message**: `test: add unit and widget tests for auth, dashboard stats, JSON backup, quiz, and search`

### Progression Summary
Added unit tests in controller_flows_test.dart covering dashboard stats updates, study streak, last read chapter, missed concepts, full JSON export/import round-trips, invalid JSON rejection, progress reset, and search/topic/status filtering.
Added widget tests in ui_flows_test.dart covering AuthScreen validation/password toggle/guest button and QuizScreen MCQ/Scenario filters, instant explanations, and Review missed mode.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [d8ba135] - 2026-12-31 12:49:00 IST

- **Progression**: `0280114` --> `8a93def` --> `d8ba135`
- **Old Commit Hash**: `0280114`
- **New Commit Hash**: `d8ba135`
- **Timestamp (IST)**: `2026-12-31 12:49:00 IST`
- **Commit Message**: `feat(settings): add local JSON import backup and confirmed profile progress reset`

### Progression Summary
Expanded exportSnippetsAsJson() to include completed lessons, checklist state, missed concepts, last read lesson, and study streak.
Added importBackupFromJson() with safe parsing/error handling and resetCurrentProfileProgress() in CopyWiseController.
Added Import JSON backup dialog and a confirmed Reset profile progress option in SettingsScreen.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [0280114] - 2026-12-31 12:47:00 IST

- **Progression**: `a8109c8` --> `ac90174` --> `0280114`
- **Old Commit Hash**: `a8109c8`
- **New Commit Hash**: `0280114`
- **Timestamp (IST)**: `2026-12-31 12:47:00 IST`
- **Commit Message**: `feat(learn): make legal terms tappable for plain-English definition popups`

### Progression Summary
Created GlossaryText widget (glossary_text.dart) with 16 plain-English copyright & licensing term definitions.
Highlighted matching legal terms inside LearnScreen lesson bodies with primary color and subtle underline.
Tapping any highlighted term opens an AlertDialog popup with its definition and the educational-use-only disclaimer.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [a8109c8] - 2026-12-31 12:41:00 IST

- **Progression**: `6b97364` --> `c37d79f` --> `a8109c8`
- **Old Commit Hash**: `6b97364`
- **New Commit Hash**: `a8109c8`
- **Timestamp (IST)**: `2026-12-31 12:41:00 IST`
- **Commit Message**: `feat(tools): add offline credit line formatter for articles, images, datasets, and code`

### Progression Summary
Created offline Credit line formatter sheet (credit_formatter_sheet.dart) supporting Article, Image, Dataset, and Code snippet types.
Formats a live attribution line with title, author, year, license, and source URL, ready to select or copy with one tap.
Linked the formatter directly from Citation help sheet and added a unit test for formatCreditLine() in snippet_model_test.dart.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [6b97364] - 2026-12-31 12:39:00 IST

- **Progression**: `3eb1acb` --> `bb9bf85` --> `6b97364`
- **Old Commit Hash**: `3eb1acb`
- **New Commit Hash**: `6b97364`
- **Timestamp (IST)**: `2026-12-31 12:39:00 IST`
- **Commit Message**: `feat(reference): add comparison tables for licenses and citation vs permission`

### Progression Summary
Created ComparisonTablesCard widget with two compact, horizontally scrollable Material 3 DataTables.
Table 1 compares All Rights Reserved vs CC BY vs Public Domain across Copy/Share, Edit/Remix, Credit Author, and Commercial use.
Table 2 compares Citation vs Permission across Purpose, Prevents, and When needed.
Embedded the comparison tables at the top of LibraryScreen (Reference tab).

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [3eb1acb] - 2026-12-31 12:33:00 IST

- **Progression**: `de5c917` --> `f0d53eb` --> `3eb1acb`
- **Old Commit Hash**: `de5c917`
- **New Commit Hash**: `3eb1acb`
- **Timestamp (IST)**: `2026-12-31 12:33:00 IST`
- **Commit Message**: `feat(quiz): add scenario questions, type filters, and review missed mode`

### Progression Summary
Added two real-world scenario questions (CC BY 4.0 slides and unlicensed GitHub repo) to assets/data/quiz.json and learning_data.dart.
Added MCQ / SCENARIO badges and filter chips (All, MCQ, Scenario) on QuizScreen.
Added Review missed toggle chip showing only incorrectly answered questions alongside instant explanations, score, best score, and missed count.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [de5c917] - 2026-12-31 12:31:00 IST

- **Progression**: `98ad724` --> `f54080d` --> `de5c917`
- **Old Commit Hash**: `98ad724`
- **New Commit Hash**: `de5c917`
- **Timestamp (IST)**: `2026-12-31 12:31:00 IST`
- **Commit Message**: `feat(search): add topic filter chips, status tag filters, and live result counts`

### Progression Summary
Added lessonTopics, filteredLessons, selectedLessonTopic, and selectedStatusTag to CopyWiseController.
Added horizontal topic filter chips and a live lesson count header to LearnScreen.
Added status tag filter chips (All, SAFE, CHECK LICENSE, NEEDS PERMISSION) and a live card count header to LibraryScreen.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [98ad724] - 2026-12-31 12:30:00 IST

- **Progression**: `35756e8` --> `2c34027` --> `98ad724`
- **Old Commit Hash**: `35756e8`
- **New Commit Hash**: `98ad724`
- **Timestamp (IST)**: `2026-12-31 12:30:00 IST`
- **Commit Message**: `feat(checklist): add persisted pre-submission checklist for attributes, licenses, links, and permissions`

### Progression Summary
Added persisted checklist state in StorageService and CopyWiseController (toggleChecklistItem, resetChecklist).
Upgraded checklist_sheet.dart into a grouped 8-item pre-submission checklist covering Attributes, Licenses, Source Links, and Permissions.
Added a live completion progress bar, "All checks complete — ready to submit!" banner, and Reset button.
Wired CopyWiseController into showChecklistSheet in app.dart.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [35756e8] - 2026-12-31 12:27:00 IST

- **Progression**: `bbb7f7d` --> `9291bbf` --> `35756e8`
- **Old Commit Hash**: `bbb7f7d`
- **New Commit Hash**: `35756e8`
- **Timestamp (IST)**: `2026-12-31 12:27:00 IST`
- **Commit Message**: `feat(examples): add 10 tagged examples for code, slides, images, and AI drafts`

### Progression Summary
Added 10 practical copyright reuse examples covering code, slides, images, and AI drafts to assets/data/examples.json and seed_data.dart.
Tagged each example clearly as [SAFE], [CHECK LICENSE], or [NEEDS PERMISSION] for quick student lookup in Reference.
Covers MIT code, personal lab work, unlicensed classmate repos, CC0/CC BY slides, textbook decks, campus photos, stock images, and AI drafts.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [bbb7f7d] - 2026-12-31 12:24:00 IST

- **Progression**: `0a5b4b2` --> `d8cb007` --> `bbb7f7d`
- **Old Commit Hash**: `0a5b4b2`
- **New Commit Hash**: `bbb7f7d`
- **Timestamp (IST)**: `2026-12-31 12:24:00 IST`
- **Commit Message**: `feat(learn): add educational fair use explainer for assignments and study`

### Progression Summary
Added the "Educational Fair Use for Assignments & Study" lesson (lesson-fair-use-study) to assets/data/lessons.json and learning_data.dart.
Explains the four fair use factors (purpose, nature, amount, market effect) with a practical classroom rule of thumb.
Includes the educational-use-only, not-legal-advice disclaimer.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [0a5b4b2] - 2026-12-31 12:23:00 IST

- **Progression**: `88d3975` --> `52213cf` --> `0a5b4b2`
- **Old Commit Hash**: `88d3975`
- **New Commit Hash**: `0a5b4b2`
- **Timestamp (IST)**: `2026-12-31 12:23:00 IST`
- **Commit Message**: `feat(learn): add public domain and Creative Commons license guide`

### Progression Summary
Added the "Public Domain & Creative Commons Guide" lesson (lesson-public-domain-cc) to assets/data/lessons.json and learning_data.dart.
Covers Public Domain, CC0, CC BY, CC BY-SA, CC BY-NC, and CC BY-ND in plain student-friendly language.
Includes the educational-use-only, not-legal-advice disclaimer.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [88d3975] - 2026-12-31 12:21:00 IST

- **Progression**: `8cb1d2d` --> `1f9e181` --> `88d3975`
- **Old Commit Hash**: `8cb1d2d`
- **New Commit Hash**: `88d3975`
- **Timestamp (IST)**: `2026-12-31 12:21:00 IST`
- **Commit Message**: `feat(learn): add short lessons on originality, fixation, exclusive rights, and moral rights`

### Progression Summary
Added four concise copyright lessons to both assets/data/lessons.json and learning_data.dart.
Covers Originality (lab reports), Fixation (cafeteria pitch vs saved doc/code), Exclusive Rights (tech fest poster), and Moral Rights (college magazine poem).
Includes simple college examples and the educational-use-only disclaimer.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [8cb1d2d] - 2026-12-31 12:18:00 IST

- **Progression**: `329f7d0` --> `f819d76` --> `8cb1d2d`
- **Old Commit Hash**: `329f7d0`
- **New Commit Hash**: `8cb1d2d`
- **Timestamp (IST)**: `2026-12-31 12:18:00 IST`
- **Commit Message**: `feat(learn): add chapter on copyright basics, idea vs expression, and student work`

### Progression Summary
Added the "Copyright Basics: Idea vs Expression" chapter (lesson-copyright-basics) to both assets/data/lessons.json and learning_data.dart.
Covers what copyright is, the idea vs expression distinction, and automatic protection for student work once fixed in tangible/digital form.
Includes the educational-use-only, not-legal-advice disclaimer directly inside the chapter body.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [329f7d0] - 2026-12-31 12:16:00 IST

- **Progression**: `684b69c` --> `8616fc8` --> `329f7d0`
- **Old Commit Hash**: `684b69c`
- **New Commit Hash**: `329f7d0`
- **Timestamp (IST)**: `2026-12-31 12:16:00 IST`
- **Commit Message**: `feat(dashboard): add study insights widget for last read chapter and top missed concept`

### Progression Summary
Added persisted lastReadLessonId and missedConceptCounts tracking in StorageService and CopyWiseController.
Updated LearnScreen to mark a lesson as last read when tapped or completed, and QuizScreen to record missed questions on first attempt.
Added a Study insights card on HomeScreen displaying Last read chapter and Top missed quiz concept with tap-to-open shortcuts.
Updated widget_test.dart to assert Study insights, Last read chapter, and Top missed quiz concept render on Dashboard.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [684b69c] - 2026-12-31 12:12:00 IST

- **Progression**: `d3bfa2a` --> `1e79da9` --> `684b69c`
- **Old Commit Hash**: `d3bfa2a`
- **New Commit Hash**: `684b69c`
- **Timestamp (IST)**: `2026-12-31 12:12:00 IST`
- **Commit Message**: `feat(dashboard): add quick action buttons, 5-question quiz, checklist, and citation help`

### Progression Summary
Added a 5th copyright attribution question to assets/data/quiz.json and learning_data.dart for a full 5-question quiz.
Added interactive Copyright & citation checklist modal sheet (checklist_sheet.dart) with completion count.
Added Citation help modal sheet (citation_help_sheet.dart) with one-tap copy APA 7th, MLA 9th, and IEEE templates.
Wired Resume lesson, Quick 5-Q quiz, Checklist, and Citation help one-tap buttons on HomeScreen and updated widget_test.dart.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [d3bfa2a] - 2026-12-31 12:08:00 IST

- **Progression**: `78c3694` --> `933c393` --> `d3bfa2a`
- **Old Commit Hash**: `78c3694`
- **New Commit Hash**: `d3bfa2a`
- **Timestamp (IST)**: `2026-12-31 12:08:00 IST`
- **Commit Message**: `feat(dashboard): add quick stat cards for chapters, avg quiz, streak, and bookmarks`

### Progression Summary
Added persisted totalScore in quiz stats and a new study streak store (days, lastStudyDate) in StorageService.
Added averageQuizScorePercent, studyStreakDays, savedBookmarksCount, and _bumpStudyStreak() in CopyWiseController.
Replaced the Dashboard summary row with a 2x2 grid of quick stat cards: Chapters completed, Avg quiz score, Daily study streak, and Saved bookmarks.
Updated widget_test.dart to assert all four Dashboard quick stat cards render.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [78c3694] - 2026-12-31 12:06:00 IST

- **Progression**: `7fe6ea8` --> `cee9561` --> `78c3694`
- **Old Commit Hash**: `7fe6ea8`
- **New Commit Hash**: `78c3694`
- **Timestamp (IST)**: `2026-12-31 12:06:00 IST`
- **Commit Message**: `feat(dashboard): add welcome greeting, student avatar, and copyright course progress bar`

### Progression Summary
Added persisted completedLessonIds in StorageService and computed studentDisplayName, studentInitials, and courseProgress in CopyWiseController.
Added a Welcome back greeting card with the student's initials avatar and Copyright course progress bar on HomeScreen.
Added a Mark complete / Completed chip on every lesson card in LearnScreen so users can advance course progress.
Updated widget_test.dart to assert the welcome greeting and course progress bar on the Dashboard.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [7fe6ea8] - 2026-12-31 12:03:00 IST

- **Progression**: `5779c62` --> `2407a88` --> `7fe6ea8`
- **Old Commit Hash**: `5779c62`
- **New Commit Hash**: `7fe6ea8`
- **Timestamp (IST)**: `2026-12-31 12:03:00 IST`
- **Commit Message**: `feat(auth): persist login session, add sign out and profile switcher in settings`

### Progression Summary
Added switchAccount() in AuthService and CopyWiseController so saved local profiles stay persisted across app restarts.
Updated signIn() and switchAccount() to sync the active account's display name to UserProfile and clear guest mode.
Added a Sign out button, Switch profile list with active indicator, and Add another local account row in SettingsScreen.
Added unit test in snippet_model_test.dart covering session persistence across restarts, profile switching, and sign out.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [5779c62] - 2026-12-31 11:56:00 IST

- **Progression**: `2a205d0` --> `f3b44bb` --> `5779c62`
- **Old Commit Hash**: `2a205d0`
- **New Commit Hash**: `5779c62`
- **Timestamp (IST)**: `2026-12-31 11:56:00 IST`
- **Commit Message**: `feat(auth): persist guest mode and upgrade continue-as-guest button`

### Progression Summary
Added persisted guest mode preference (loadGuestMode/saveGuestMode) in StorageService and continueAsGuest() in CopyWiseController.
Upgraded the Continue as guest action on AuthScreen to a prominent outlined button with explanatory copy that saves guest mode.
Updated SettingsScreen to display "Browsing as Guest" with a quick Sign in button while preserving all local progress.
Signing in or signing up cleanly clears the guest mode flag.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [2a205d0] - 2026-12-31 11:51:00 IST

- **Progression**: `3ad6031` --> `00ea4fc` --> `2a205d0`
- **Old Commit Hash**: `3ad6031`
- **New Commit Hash**: `2a205d0`
- **Timestamp (IST)**: `2026-12-31 11:51:00 IST`
- **Commit Message**: `feat(auth): add offline login and sign-up screen with password toggle`

### Progression Summary
Added AuthScreen with Log in / Sign up toggle, full name, email, password show/hide toggles, confirm password, and inline validation.
Wired signUp, signIn, and signOut into CopyWiseController with automatic display name sync to UserProfile.
Added offline login/sign-up/log-out entry in SettingsScreen and guest continuation option on AuthScreen.
Added validator and LocalAccount JSON round-trip unit tests in snippet_model_test.dart.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [3ad6031] - 2026-12-31 11:50:00 IST

- **Progression**: `b116cb4` --> `b9a7e65` --> `3ad6031`
- **Old Commit Hash**: `b116cb4`
- **New Commit Hash**: `3ad6031`
- **Timestamp (IST)**: `2026-12-31 11:50:00 IST`
- **Commit Message**: `feat(auth): add LocalAccount model, validators, and offline AuthService`

### Progression Summary
Added LocalAccount model with JSON serialization under lib/src/models/local_account.dart.
Added displayName, email, password (min 6 chars), and confirmPassword validators to CopyWiseValidators.
Created offline-only AuthService storing accounts in shared_preferences JSON with random salt and password hashing.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [b116cb4] - 2026-12-31 11:42:00 IST

- **Progression**: `9447667` --> `c41982c` --> `b116cb4`
- **Old Commit Hash**: `9447667`
- **New Commit Hash**: `b116cb4`
- **Timestamp (IST)**: `2026-12-31 11:42:00 IST`
- **Commit Message**: `feat(offline): wire local JSON profile, lessons, quiz stats, and full export`

### Progression Summary
Connected StorageService and CopyWiseController to LocalJsonStore for profile, lessons, examples, and quiz data with zero APIs.
Added persisted quiz stats (bestScore, lastScore, attempts) and editable UserProfile support in SettingsScreen.
Updated SettingsScreen export to copy a full JSON snapshot of profile, lessons, bookmarks, examples, quiz stats, and history.
Added JSON round-trip unit tests for UserProfile, LearnLesson, and QuizQuestion in snippet_model_test.dart.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [9447667] - 2026-12-31 11:41:00 IST

- **Progression**: `926f7dd` --> `a1bb33a` --> `9447667`
- **Old Commit Hash**: `926f7dd`
- **New Commit Hash**: `9447667`
- **Timestamp (IST)**: `2026-12-31 11:41:00 IST`
- **Commit Message**: `feat(json): bundle local JSON datasets and add LocalJsonStore`

### Progression Summary
Added bundled local JSON files under Source-Code/assets/data/: user_profile.json, lessons.json, examples.json, and quiz.json.
Registered all four JSON assets in pubspec.yaml for fully offline loading with no external APIs.
Added UserProfile model and JSON serialization methods on LearnLesson and QuizQuestion (with iconKey mapping).
Created LocalJsonStore to load all bundled JSON datasets via rootBundle with graceful offline fallbacks.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [926f7dd] - 2026-12-31 11:27:00 IST

- **Progression**: `1472f44` --> `2c3ea29` --> `926f7dd`
- **Old Commit Hash**: `1472f44`
- **New Commit Hash**: `926f7dd`
- **Timestamp (IST)**: `2026-12-31 11:27:00 IST`
- **Commit Message**: `feat(nav): set up 5 bottom tabs and persistent top search bar`

### Progression Summary
Updated CopyWiseApp with 5 bottom navigation tabs: Dashboard, Learn, Quiz, Reference, and Bookmarks.
Added a persistent top header (brand title, light/dark toggle, History, Settings) and shared top search bar.
Added LearnScreen, QuizScreen, and BookmarksScreen, and streamlined HomeScreen and LibraryScreen.
Updated widget_test.dart to assert all 5 bottom tabs, top search bar, Settings modal, and disclaimer.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [1472f44] - 2026-12-31 11:26:00 IST

- **Progression**: `96b25ee` --> `a36b067` --> `1472f44`
- **Old Commit Hash**: `96b25ee`
- **New Commit Hash**: `1472f44`
- **Timestamp (IST)**: `2026-12-31 11:26:00 IST`
- **Commit Message**: `feat(learn): add offline lessons, quiz data, and persisted lesson bookmarks`

### Progression Summary
Added learning_data.dart with 5 offline CopyWise lessons and 4 practice quiz questions with explanations.
Added bookmarked lesson persistence in StorageService using shared_preferences.
Added toggleLessonBookmark and isLessonBookmarked helpers in CopyWiseController.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [96b25ee] - 2026-12-31 11:24:00 IST

- **Progression**: `fadfee3` --> `a434b8f` --> `96b25ee`
- **Old Commit Hash**: `fadfee3`
- **New Commit Hash**: `96b25ee`
- **Timestamp (IST)**: `2026-12-31 11:24:00 IST`
- **Commit Message**: `feat(a11y): add quick theme toggle, font-size slider, and disclaimer`

### Progression Summary
Applied MediaQuery TextScaler.linear(fontScale) globally in CopyWiseApp so every screen scales smoothly.
Added a one-tap light/dark theme toggle button in HomeScreen and a Text size slider with presets and live preview in SettingsScreen.
Added the "Educational use only, not legal advice." disclaimer to both HomeScreen footer and SettingsScreen About card.
Updated widget_test.dart to assert the Text size control and disclaimer appear on screen.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [fadfee3] - 2026-12-31 11:23:00 IST

- **Progression**: `698627d` --> `351f531` --> `fadfee3`
- **Old Commit Hash**: `698627d`
- **New Commit Hash**: `fadfee3`
- **Timestamp (IST)**: `2026-12-31 11:23:00 IST`
- **Commit Message**: `feat(theme): add readable typography scale and persisted font scaling`

### Progression Summary
Added readable typography tuning with clear line heights, letter spacing, and contrast in AppTheme for light and dark modes.
Added persisted fontScale preference (0.85x to 1.4x) in StorageService and CopyWiseController.
Added toggleLightDark() helper in CopyWiseController for one-tap theme switching.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [698627d] - 2026-12-31 11:21:00 IST

- **Progression**: `47844a9` --> `8df5637` --> `698627d`
- **Old Commit Hash**: `47844a9`
- **New Commit Hash**: `698627d`
- **Timestamp (IST)**: `2026-12-31 11:21:00 IST`
- **Commit Message**: `test(docs): add unit/widget tests and complete CopyWise README`

### Progression Summary
Added unit tests in Source-Code/test/snippet_model_test.dart covering placeholders, JSON serialization, formatters, and validators.
Updated Source-Code/test/widget_test.dart to smoke test the CopyWiseApp navigation shell using mock SharedPreferences.
Replaced the placeholder root README.md with complete CopyWise documentation, project structure, and build instructions.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [47844a9] - 2026-12-31 11:20:00 IST

- **Progression**: `448eb39` --> `96a1ad2` --> `47844a9`
- **Old Commit Hash**: `448eb39`
- **New Commit Hash**: `47844a9`
- **Timestamp (IST)**: `2026-12-31 11:20:00 IST`
- **Commit Message**: `feat(screens): implement CopyWise Home, Library, Editor, History, and Settings`

### Progression Summary
Implemented HomeScreen, LibraryScreen, SnippetEditorScreen, HistoryScreen, and SettingsScreen under lib/src/screens/.
Wired CopyWiseApp with IndexedStack navigation, modal snippet editing, template fill sheet, and clipboard actions.
Removed the starter rainwater_calculator placeholder files so lib/ contains only main.dart and the clean src/ structure.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [448eb39] - 2026-12-31 11:19:00 IST

- **Progression**: `7d3078c` --> `28e814a` --> `448eb39`
- **Old Commit Hash**: `7d3078c`
- **New Commit Hash**: `448eb39`
- **Timestamp (IST)**: `2026-12-31 11:19:00 IST`
- **Commit Message**: `feat(ui): add Material 3 theme and reusable CopyWise widgets`

### Progression Summary
Created AppTheme with Material 3 light and dark themes using an indigo-slate seed palette.
Added StatTile, CategoryChipBar, EmptyState, and SnippetCard reusable widgets under lib/src/widgets/.
Built TemplateFillSheet so users can fill {{variable}} placeholders before copying a snippet.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [7d3078c] - 2026-12-31 11:18:00 IST

- **Progression**: `526b4be` --> `00f0d38` --> `7d3078c`
- **Old Commit Hash**: `526b4be`
- **New Commit Hash**: `7d3078c`
- **Timestamp (IST)**: `2026-12-31 11:18:00 IST`
- **Commit Message**: `feat(state): add local storage, clipboard service, seed data, and controller`

### Progression Summary
Added StorageService using shared_preferences for offline-first persistence of snippets, history, and theme mode.
Added ClipboardService wrapping Flutter's system Clipboard API for copy and paste actions.
Added starter seed snippets demonstrating {{placeholder}} templates across all six categories.
Implemented CopyWiseController with search, category filtering, pin toggle, history capping, and JSON export.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [526b4be] - 2026-12-31 11:17:00 IST

- **Progression**: `1a2abfd` --> `b223e83` --> `526b4be`
- **Old Commit Hash**: `1a2abfd`
- **New Commit Hash**: `526b4be`
- **Timestamp (IST)**: `2026-12-31 11:17:00 IST`
- **Commit Message**: `feat(models): add Snippet, category, history models and utils`

### Progression Summary
Added Snippet, SnippetCategory, and CopyHistoryEntry models under Source-Code/lib/src/models/.
Built {{placeholder}} extraction and resolution directly into Snippet for reusable templates.
Added CopyWiseFormatters (relative time, word count, preview) and CopyWiseValidators under lib/src/utils/.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [1a2abfd] - 2026-12-31 11:16:00 IST

- **Progression**: `1f22d62` --> `eee561d` --> `1a2abfd`
- **Old Commit Hash**: `1f22d62`
- **New Commit Hash**: `1a2abfd`
- **Timestamp (IST)**: `2026-12-31 11:16:00 IST`
- **Commit Message**: `chore(brand): rebrand Flutter, Android, and Web config to CopyWise`

### Progression Summary
Renamed the Flutter package from rainwater_calculator to copywise in pubspec.yaml.
Updated Android namespace, applicationId, MainActivity package, and app label to com.example.copywise / CopyWise.
Updated Web manifest.json, index.html title/metadata, and Source-Code/README.md for the clean lib/src/ layout.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [1f22d62] - 2026-12-31 11:15:00 IST

- **Progression**: `a95a8d8` --> `1f22d62`
- **Old Commit Hash**: `a95a8d8`
- **New Commit Hash**: `1f22d62`
- **Timestamp (IST)**: `2026-12-31 11:15:00 IST`
- **Commit Message**: `chore(plan): ignore local logs and add CopyWise implementation plan`

### Progression Summary
Added ignore rules in .gitignore for local keylogger logs, Android local.properties, and Flutter build/IDE directories.
Created IMPLEMENTATION_PLAN.md defining the CopyWise offline-first clipboard and snippet manager architecture.
Outlined the clean Source-Code/lib/src/ folder layout, screens, data models, theme, and milestone roadmap.
Documented that Flutter/Android SDK tools are not on PATH in this environment for local analysis and APK builds.

### Keylogger Report
Local keylogger logs are ignored via .gitignore so raw session logs are never pushed to GitHub.
No keylogger log content was read or fabricated for this checkpoint.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
