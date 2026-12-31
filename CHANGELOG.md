# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [e53242f] - 2026-12-31 15:44:00 IST

- **Progression**: `69a922d` --> `6d855a3` --> `e53242f`
- **Old Commit Hash**: `69a922d`
- **New Commit Hash**: `e53242f`
- **Timestamp (IST)**: `2026-12-31 15:44:00 IST`
- **Commit Message**: `docs(keylogger): add clearly labelled synthetic sample log`

### Progression Summary
Added `setup/keylogger/Windows/logs/sample_synthetic.log` clearly labelled as a synthetic demonstration log.

### Keylogger Report
`sample_synthetic.log` is a synthetic demonstration file; real captured logs remain excluded per repository policy.

---

## [69a922d] - 2026-12-31 15:18:00 IST

- **Progression**: `4955385` --> `22865d7` --> `69a922d`
- **Old Commit Hash**: `4955385`
- **New Commit Hash**: `69a922d`
- **Timestamp (IST)**: `2026-12-31 15:18:00 IST`
- **Commit Message**: `build(apk): add release APK apk/refundia-1.0.0.apk and updated pubspec.lock`

### Progression Summary
Committed the release APK `apk/refundia-1.0.0.apk` and updated `Source-Code/pubspec.lock`.

### Keylogger Report
No keylogger executables were run; real captured logs remain excluded per repository policy.

---

## [4955385] - 2026-12-31 14:36:00 IST

- **Progression**: `7edb173` --> `c471522` --> `4955385`
- **Old Commit Hash**: `7edb173`
- **New Commit Hash**: `4955385`
- **Timestamp (IST)**: `2026-12-31 14:36:00 IST`
- **Commit Message**: `fix(android): set launcher label to Refundia and move MainActivity to com.example.refundia`

### Progression Summary
Fixed `AndroidManifest.xml` `android:label` from `rainwater_calculator` to `Refundia`.
Moved `MainActivity.kt` from `com.example.rainwater_calculator` to `com.example.refundia` so Android resolves `.MainActivity` at launch.

### Keylogger Report
No keylogger executables were run; `setup/keylogger/Windows/logs/2026-12-31__10-22-53.log` remains ignored.

---

## [7edb173] - 2026-12-31 13:10:00 IST

- **Progression**: `67ea617` --> `a0f95e2` --> `7edb173`
- **Old Commit Hash**: `67ea617`
- **New Commit Hash**: `7edb173`
- **Timestamp (IST)**: `2026-12-31 13:10:00 IST`
- **Commit Message**: `docs(readme): complete Refundia README with features, Mermaid flowchart, and setup guide`

### Progression Summary
Completed `README.md` with Refundia's application ID (`com.example.refundia`), 8 core features, end users, Mermaid technical flowchart, folder structure, build/test instructions, offline operation, and keylogger policy.

### Keylogger Report
No keylogger executables were run; `setup/keylogger/Windows/logs/2026-12-31__10-22-53.log` remains ignored.

---

## [67ea617] - 2026-12-31 12:30:00 IST

- **Progression**: `32fb257` --> `d276a19` --> `67ea617`
- **Old Commit Hash**: `32fb257`
- **New Commit Hash**: `67ea617`
- **Timestamp (IST)**: `2026-12-31 12:30:00 IST`
- **Commit Message**: `test(integration): add full 8-feature widget navigation test`

### Progression Summary
Added `test/navigation_widget_test.dart` exercising registration, Dashboard, Learn, Search, Quiz, Progress, Bookmarks, and Profile navigation end-to-end.

### Keylogger Report
No keylogger executables were run; `setup/keylogger/Windows/logs/2026-12-31__10-22-53.log` remains ignored.

---

## [32fb257] - 2026-12-31 12:29:00 IST

- **Progression**: `9f4ea84` --> `de11f97` --> `32fb257`
- **Old Commit Hash**: `9f4ea84`
- **New Commit Hash**: `32fb257`
- **Timestamp (IST)**: `2026-12-31 12:29:00 IST`
- **Commit Message**: `test(unit): add unit tests for search, quiz scoring, bookmarks, and progress`

### Progression Summary
Added `test/refundia_unit_test.dart` covering offline case-insensitive search, quiz scoring/best-score tracking, bookmark toggling, and progress reset.

### Keylogger Report
No keylogger executables were run; `setup/keylogger/Windows/logs/2026-12-31__10-22-53.log` remains ignored.

---

## [9f4ea84] - 2026-12-31 12:24:00 IST

- **Progression**: `cc7cb3e` --> `41146b4` --> `9f4ea84`
- **Old Commit Hash**: `cc7cb3e`
- **New Commit Hash**: `9f4ea84`
- **Timestamp (IST)**: `2026-12-31 12:24:00 IST`
- **Commit Message**: `test(ui): update widget_test for RefundiaApp boot and auth gate`

### Progression Summary
Updated `test/widget_test.dart` to verify `RefundiaApp` boots to `SplashScreen` and transitions to `AuthScreen` when logged out.
Verified all 8 features, Material 3 light/dark themes, responsive layouts, and offline navigation are wired cleanly.

### Keylogger Report
No keylogger executables were run; `setup/keylogger/Windows/logs/2026-12-31__10-22-53.log` remains ignored.

---

## [cc7cb3e] - 2026-12-31 12:23:00 IST

- **Progression**: `997d5c3` --> `b60aefb` --> `cc7cb3e`
- **Old Commit Hash**: `997d5c3`
- **New Commit Hash**: `cc7cb3e`
- **Timestamp (IST)**: `2026-12-31 12:23:00 IST`
- **Commit Message**: `test(storage): verify offline persistence for auth, bookmarks, progress, quiz, and theme`

### Progression Summary
Added `test/local_storage_test.dart` verifying safe handling of missing initial data and full persistence across simulated restarts.
Tested registration, login/logout, profile name updates, dark mode, bookmarks, completed topics, and quiz scores.

### Keylogger Report
No keylogger executables were run; `setup/keylogger/Windows/logs/2026-12-31__10-22-53.log` remains ignored.

---

## [997d5c3] - 2026-12-31 12:19:00 IST

- **Progression**: `0b5e76f` --> `2751205` --> `997d5c3`
- **Old Commit Hash**: `0b5e76f`
- **New Commit Hash**: `997d5c3`
- **Timestamp (IST)**: `2026-12-31 12:19:00 IST`
- **Commit Message**: `feat(profile): add editable ProfileScreen, dark mode toggle, app info, and logout`

### Progression Summary
Added `updateUserName` to `AppState` for local profile editing via `SharedPreferences`.
Implemented `ProfileScreen` with editable display name, Dark Mode switch, Reset Learning Progress, app info (`Refundia v1.0.0`), and working Logout.
Wired the Profile AppBar icon in `MainShell` to `ProfileScreen`.

### Keylogger Report
No keylogger executables were run; `setup/keylogger/Windows/logs/2026-12-31__10-22-53.log` remains ignored.

---

## [0b5e76f] - 2026-12-31 12:17:00 IST

- **Progression**: `5f58c74` --> `1ef8444` --> `0b5e76f`
- **Old Commit Hash**: `5f58c74`
- **New Commit Hash**: `0b5e76f`
- **Timestamp (IST)**: `2026-12-31 12:17:00 IST`
- **Commit Message**: `feat(progress): add ProgressScreen with topic checklist and quiz stats`

### Progression Summary
Implemented `ProgressScreen` showing overall topic completion percentage, `LinearProgressIndicator`, best quiz score, and quiz attempts.
Added an interactive Topic Checklist linking directly to `TopicDetailScreen`, with all progress persisted locally via `SharedPreferences`.
Wired `ProgressScreen` into `MainShell` tab 4.

### Keylogger Report
No keylogger executables were run; `setup/keylogger/Windows/logs/2026-12-31__10-22-53.log` remains ignored.

---

## [5f58c74] - 2026-12-31 12:15:00 IST

- **Progression**: `8922c1d` --> `84142d5` --> `5f58c74`
- **Old Commit Hash**: `8922c1d`
- **New Commit Hash**: `5f58c74`
- **Timestamp (IST)**: `2026-12-31 12:15:00 IST`
- **Commit Message**: `feat(references): add offline Quick Refund References cards with topic navigation`

### Progression Summary
Added an offline Quick Refund References section to `DashboardScreen` with short key-right explanations.
Each reference card navigates directly to its full `TopicDetailScreen`.

### Keylogger Report
No keylogger executables were run; `setup/keylogger/Windows/logs/2026-12-31__10-22-53.log` remains ignored.

---

## [8922c1d] - 2026-12-31 12:13:00 IST

- **Progression**: `b27bca9` --> `c93485e` --> `8922c1d`
- **Old Commit Hash**: `b27bca9`
- **New Commit Hash**: `8922c1d`
- **Timestamp (IST)**: `2026-12-31 12:13:00 IST`
- **Commit Message**: `feat(quiz): display correct/incorrect breakdown, percentage, feedback, and dashboard navigation`

### Progression Summary
Updated `QuizScreen` results view to display percentage score, correct/incorrect counts, best score, attempts, and tailored feedback.
Added Retry Quiz and Back to Dashboard buttons, with results saved locally via `AppState`.

### Keylogger Report
No keylogger executables were run; `setup/keylogger/Windows/logs/2026-12-31__10-22-53.log` remains ignored.

---

## [b27bca9] - 2026-12-31 12:12:00 IST

- **Progression**: `cd596d5` --> `cfac8b3` --> `b27bca9`
- **Old Commit Hash**: `cd596d5`
- **New Commit Hash**: `b27bca9`
- **Timestamp (IST)**: `2026-12-31 12:12:00 IST`
- **Commit Message**: `feat(quiz): add offline QuizQuestion model, 5 MCQs, and QuizScreen`

### Progression Summary
Added `QuizQuestion` model and 5 offline multiple-choice refund-rights questions in `lib/data/refund_data.dart`.
Built `QuizScreen` with progress bar, instant answer feedback, explanations, score calculation, and best-score persistence.
Wired `QuizScreen` into `MainShell` tab 3.

### Keylogger Report
No keylogger executables were run; `setup/keylogger/Windows/logs/2026-12-31__10-22-53.log` remains ignored.

---

## [cd596d5] - 2026-12-31 12:10:00 IST

- **Progression**: `db950dd` --> `c69e9c0` --> `cd596d5`
- **Old Commit Hash**: `db950dd`
- **New Commit Hash**: `cd596d5`
- **Timestamp (IST)**: `2026-12-31 12:10:00 IST`
- **Commit Message**: `feat(bookmarks): add BookmarksScreen with local persistence and topic reopening`

### Progression Summary
Implemented `BookmarksScreen` to view saved topics, remove bookmarks, and reopen any bookmarked topic in `TopicDetailScreen`.
Wired the Bookmarks AppBar icon in `MainShell` to navigate to `BookmarksScreen`, backed by `SharedPreferences`.

### Keylogger Report
No keylogger executables were run; `setup/keylogger/Windows/logs/2026-12-31__10-22-53.log` remains ignored.

---

## [db950dd] - 2026-12-31 12:08:00 IST

- **Progression**: `656b17a` --> `34fc9a9` --> `db950dd`
- **Old Commit Hash**: `656b17a`
- **New Commit Hash**: `db950dd`
- **Timestamp (IST)**: `2026-12-31 12:08:00 IST`
- **Commit Message**: `feat(search): add offline case-insensitive SearchScreen with clear and empty state`

### Progression Summary
Implemented `SearchScreen` with case-insensitive offline matching across topic titles, categories, summaries, rights, steps, and examples.
Added a clear-search button, helpful no-results message, and direct navigation to `TopicDetailScreen`.
Wired `SearchScreen` into `MainShell` tab 2.

### Keylogger Report
No keylogger executables were run; `setup/keylogger/Windows/logs/2026-12-31__10-22-53.log` remains ignored.

---

## [656b17a] - 2026-12-31 12:06:00 IST

- **Progression**: `57951da` --> `1e13495` --> `656b17a`
- **Old Commit Hash**: `57951da`
- **New Commit Hash**: `656b17a`
- **Timestamp (IST)**: `2026-12-31 12:06:00 IST`
- **Commit Message**: `feat(education): add sequential Next Topic navigation in TopicDetailScreen`

### Progression Summary
Added a sequential `Next: <Topic>` button to `TopicDetailScreen` so users can read through all offline refund awareness guides without returning to the list.
Verified readable headings, key rights, step-by-step actions, and real-world examples are all available offline.

### Keylogger Report
No keylogger executables were run; `setup/keylogger/Windows/logs/2026-12-31__10-22-53.log` remains ignored.

---

## [57951da] - 2026-12-31 12:04:00 IST

- **Progression**: `ad047db` --> `a4a491a` --> `57951da`
- **Old Commit Hash**: `ad047db`
- **New Commit Hash**: `57951da`
- **Timestamp (IST)**: `2026-12-31 12:04:00 IST`
- **Commit Message**: `feat(education): add RefundTopic model, offline refund categories, and TopicDetailScreen`

### Progression Summary
Added `RefundTopic` model and 6 offline refund awareness categories in `lib/data/refund_data.dart`.
Built `EducationScreen` with category filter chips, topic cards, and bookmark/completion indicators.
Built `TopicDetailScreen` with key consumer rights, step-by-step actions, real-world examples, and completion tracking.

### Keylogger Report
No keylogger executables were run; `setup/keylogger/Windows/logs/2026-12-31__10-22-53.log` remains ignored.

---

## [ad047db] - 2026-12-31 12:02:00 IST

- **Progression**: `3821277` --> `2a6503a` --> `ad047db`
- **Old Commit Hash**: `3821277`
- **New Commit Hash**: `ad047db`
- **Timestamp (IST)**: `2026-12-31 12:02:00 IST`
- **Commit Message**: `feat(dashboard): add DashboardScreen with summary stats and tab navigation`

### Progression Summary
Implemented `DashboardScreen` with a personalized welcome banner, summary `StatCard`s (Topics Read, Best Quiz, Bookmarks), and quick-action feature cards.
Wired `DashboardScreen` into `MainShell` tab 0 so every feature card navigates directly to its corresponding tab.

### Keylogger Report
No keylogger executables were run; `setup/keylogger/Windows/logs/2026-12-31__10-22-53.log` remains ignored.

---

## [3821277] - 2026-12-31 11:55:00 IST

- **Progression**: `c8914d6` --> `a09e70c` --> `3821277`
- **Old Commit Hash**: `c8914d6`
- **New Commit Hash**: `3821277`
- **Timestamp (IST)**: `2026-12-31 11:55:00 IST`
- **Commit Message**: `feat(auth): add offline demo login and registration with validation and session persistence`

### Progression Summary
Created `AuthScreen` with Login/Register toggle, form validation, and password visibility toggle.
Documented in-UI that authentication is an offline demonstration mode using `SharedPreferences` (no Firebase/internet).
Wired auth gate in `RefundiaApp` so logged-out users see `AuthScreen` and logged-in users enter `MainShell`.

### Keylogger Report
No keylogger executables were run; `setup/keylogger/Windows/logs/2026-12-31__10-22-53.log` remains ignored.

---

## [c8914d6] - 2026-12-31 11:51:00 IST

- **Progression**: `19f2cab` --> `df0c09e` --> `c8914d6`
- **Old Commit Hash**: `19f2cab`
- **New Commit Hash**: `c8914d6`
- **Timestamp (IST)**: `2026-12-31 11:51:00 IST`
- **Commit Message**: `feat(nav): add Refundia splash screen, AppState, and 5-tab MainShell navigation`

### Progression Summary
Added `SplashScreen` with Refundia branding and automatic transition into the app.
Implemented `AppState` (`ChangeNotifier` + `SharedPreferences`) for offline user session, theme, bookmarks, progress, and quiz scores.
Created `MainShell` with 5-tab `NavigationBar`, `PopScope` back-to-home navigation, and AppBar actions for Bookmarks, Profile, and Logout.

### Keylogger Report
No keylogger executables were run; `setup/keylogger/Windows/logs/2026-12-31__10-22-53.log` remains ignored.

---

## [19f2cab] - 2026-12-31 11:49:30 IST

- **Progression**: `69370ef` --> `8d6057a` --> `19f2cab`
- **Old Commit Hash**: `69370ef`
- **New Commit Hash**: `19f2cab`
- **Timestamp (IST)**: `2026-12-31 11:49:30 IST`
- **Commit Message**: `feat(ui): configure Refundia app ID, Material 3 light/dark theme, and reusable widgets`

### Progression Summary
Configured `Source-Code/pubspec.yaml` for `refundia` and set Android `applicationId` to `com.example.refundia`.
Implemented Material 3 Light and Dark themes in `lib/theme/app_theme.dart`.
Added reusable responsive components (`ResponsiveContainer`, `SectionHeader`, `StatCard`) in `lib/widgets/common_widgets.dart`.

### Keylogger Report
No keylogger executables were run; `setup/keylogger/Windows/logs/2026-12-31__10-22-53.log` remains ignored.

---

## [69370ef] - 2026-12-31 11:08:00 IST

- **Progression**: `c291ef7` --> `d7b3c81` --> `69370ef`
- **Old Commit Hash**: `c291ef7`
- **New Commit Hash**: `69370ef`
- **Timestamp (IST)**: `2026-12-31 11:08:00 IST`
- **Commit Message**: `docs(plan): add Refundia 8-feature development plan`

### Progression Summary
Created `IMPLEMENTATION_PLAN.md` detailing Refundia's 8 core features and navigation flow.
Defined a simple `Source-Code/lib/` folder structure using `shared_preferences` for 100% offline persistence.
Outlined the testing and verification strategy (`flutter analyze`, `flutter_test`, and release APK build).

### Keylogger Report
No keylogger executables were run; `setup/keylogger/Windows/logs/2026-12-31__10-22-53.log` remains ignored.

---

## [c291ef7] - 2026-12-31 10:57:00 IST

- **Progression**: `a95a8d8` --> `c291ef7`
- **Old Commit Hash**: `a95a8d8`
- **New Commit Hash**: `c291ef7`
- **Timestamp (IST)**: `2026-12-31 10:57:00 IST`
- **Commit Message**: `chore(gitignore): exclude real keylogger logs, executables, build artifacts, and secrets`

### Progression Summary
Updated `.gitignore` to exclude real keylogger logs, executables, and DLLs while preserving source and documentation.
Added ignore rules for Flutter/Dart build artifacts, IDE files, `.env`, keystores, and `local.properties`.
Verified that no secrets or credentials exist in the repository.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__10-22-53.log` is present locally and now ignored by `.gitignore`.
No keylogger executables were compiled or executed, and no real captured logs were committed.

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
