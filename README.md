# Refundia

> **Application Name:** Refundia  
> **Application ID:** `com.example.refundia`  
> **Platform:** Android (Flutter, 100% Offline)  
> **Latest Release:** `v1.0.0` — `apk/refundia-1.0.0.apk`

---

## Description

**Refundia** is a beginner-friendly, 100% offline Flutter Android application that helps everyday consumers understand their refund rights, return windows, and dispute steps in plain language. It organizes practical refund guides across e-commerce, travel, digital subscriptions, damaged goods, banking/UPI, and warranties, and lets users test their knowledge with an interactive quiz and track their learning progress locally.

### End Users
- **Everyday Online Shoppers & Travelers:** People who want quick, clear answers about return windows, flight cancellations, and damaged goods.
- **Students & First-Time Digital Payment Users:** Users learning how to handle failed UPI/card transactions and auto-renewing subscriptions.

---

## Eight Core Features

1. **Login / Register (Offline Demo Mode):** Local account registration, sign-in, form validation, password visibility toggle, and session persistence via `SharedPreferences` (no Firebase or internet).
2. **Dashboard:** Personalized welcome banner, learning summary cards (Topics Read, Best Quiz Score, Bookmarks), quick-action feature cards, and Quick Refund References.
3. **Refund Education:** 6 categorized plain-language refund guides with key consumer rights, step-by-step actions, real-world examples, and sequential topic navigation.
4. **Search:** Instant offline case-insensitive keyword search across all topics, categories, rights, steps, and examples.
5. **Quiz & Results:** 5-question multiple-choice quiz with progress bar, instant explanations, percentage score, correct/incorrect breakdown, and retry/dashboard navigation.
6. **Bookmarks:** Save, view, remove, and reopen refund topics for quick offline reference.
7. **Learning Progress:** Visualizes overall topic completion percentage, best quiz score, quiz attempts, and an interactive topic checklist.
8. **Profile & Settings:** Editable display name, Light/Dark theme toggle, Reset Learning Progress, app info, and working Logout.

---

## Technical Flow

```mermaid
flowchart TD
    A["SplashScreen"] --> B{"Logged In?"}
    B -- "No" --> C["AuthScreen (Login / Register)"]
    C --> D["MainShell (5-Tab Navigation)"]
    B -- "Yes" --> D
    D --> E["Tab 1: Dashboard"]
    D --> F["Tab 2: Refund Education"]
    D --> G["Tab 3: Offline Search"]
    D --> H["Tab 4: Quiz & Results"]
    D --> I["Tab 5: Learning Progress"]
    D --> J["AppBar: Bookmarks"]
    D --> K["AppBar: Profile & Settings"]
    F --> L["TopicDetailScreen"]
    G --> L
    J --> L
    K -- "Logout" --> C
```

---

## Technologies Used

| Category | Technology |
| :--- | :--- |
| **Framework & Language** | Flutter, Dart |
| **UI & Design** | Material 3 (`AppTheme` Light & Dark, responsive containers) |
| **State Management** | `ChangeNotifier` (`AppState`) |
| **Local Storage** | `shared_preferences` (100% offline) |
| **Testing** | `flutter_test` (unit, storage, and widget/navigation tests) |
| **Version Control** | Git, GitHub (`commit-progression-changelog-builder`) |

---

## Project Structure

```text
├── apk/                        # Release APK output (refundia-1.0.0.apk)
├── assets/screenshots/         # App screenshots
├── setup/                      # College template setup & keylogger docs (never executed)
├── Source-Code/                # Flutter project root
│   ├── android/                # Android config (com.example.refundia)
│   ├── lib/
│   │   ├── data/               # Static offline topics & quiz questions
│   │   ├── models/             # RefundTopic, QuizQuestion
│   │   ├── providers/          # AppState (SharedPreferences persistence)
│   │   ├── screens/            # All 8 feature screens + Splash + MainShell
│   │   ├── theme/              # Material 3 Light & Dark themes
│   │   └── widgets/            # Reusable UI components
│   └── test/                   # Unit, storage, and widget navigation tests
├── CHANGELOG.md                # Commit-by-commit progression & keylogger report
├── IMPLEMENTATION_PLAN.md      # 8-feature development plan
└── README.md                   # Project documentation
```

---

## Build & Run Instructions

```bash
cd Source-Code
flutter pub get
flutter test
flutter build apk --release
```

---

## Offline Operation & Local Storage

Refundia requires **zero internet connection, zero Firebase, and zero backend APIs**. All educational content and quiz questions are bundled locally in `Source-Code/lib/data/refund_data.dart`, and user data (account, session, bookmarks, completed topics, quiz scores, and theme preference) is persisted locally using `shared_preferences`.

---

## Testing

- `Source-Code/test/local_storage_test.dart`: Verifies missing-data safety and persistence across simulated app restarts.
- `Source-Code/test/refundia_unit_test.dart`: Verifies offline search, quiz scoring, bookmarks, and progress reset.
- `Source-Code/test/navigation_widget_test.dart`: Exercises registration, Dashboard, Learn, Search, Quiz, Progress, Bookmarks, and Profile navigation.
- `Source-Code/test/widget_test.dart`: Verifies app boot to `SplashScreen` and `AuthScreen`.

---

## Keylogger & Repository Policy

- College keylogger source and documentation under `setup/keylogger/` are preserved intact and **never executed or compiled**.
- Real captured `.log` files and binaries are excluded via `.gitignore` and never committed.
