# Refundia — Implementation Plan

## 1. Goal
Build **Refundia** (`com.example.refundia`), a beginner-friendly, 100% offline Flutter Android application that helps users understand consumer refund rights, return policies, timelines, and dispute steps in plain language, test their knowledge with quizzes, and track their learning progress locally.

## 2. Eight Core Features & Screen Navigation
1. **Login / Register (`AuthScreen`)**: Local user registration and sign-in stored in `SharedPreferences` (name, email, password). Auth gate routes signed-in users to the main shell.
2. **Dashboard (`DashboardScreen`)**: Welcome banner, quick stats (modules read, quiz score, bookmarks count), featured refund topics, and quick-action cards.
3. **Refund Education (`EducationScreen` & `TopicDetailScreen`)**: Categorized plain-language refund guides (E-Commerce, Travel & Flights, Digital Subscriptions, Damaged/Defective Goods, Banking & UPI, Warranties) with examples, key rights, and step-by-step actions.
4. **Search (`SearchScreen`)**: Instant offline keyword search across all refund topics, examples, and FAQs.
5. **Quiz / Results (`QuizScreen`)**: Interactive multiple-choice quiz on refund rights with instant feedback, score calculation, and saved quiz history.
6. **Bookmarks (`BookmarksScreen`)**: Save/remove refund topics for quick offline reference.
7. **Learning Progress (`ProgressScreen`)**: Visualizes completed topics, quiz attempts/scores, and overall completion percentage.
8. **Profile / Settings (`ProfileScreen`)**: View user info, toggle Light/Dark theme, reset local progress, and sign out.

### Navigation Structure
- **Auth Gate**: `AuthScreen` (when logged out) → `MainShell` (when logged in).
- **Bottom Navigation Bar (5 tabs)**:
  1. Dashboard
  2. Learn (Refund Education)
  3. Search
  4. Quiz
  5. Progress
- **Top AppBar Actions**: Bookmarks icon → `BookmarksScreen`; Profile icon → `ProfileScreen`.

## 3. Simple Folder Structure (`Source-Code/lib/`)
```text
lib/
├── main.dart
├── app.dart
├── theme/
│   └── app_theme.dart          # Material 3 Light & Dark themes
├── models/
│   ├── refund_topic.dart       # Topic, category, steps, examples
│   ├── quiz_question.dart      # Question, options, correctIndex, explanation
│   └── user_profile.dart       # Local user account model
├── data/
│   └── refund_data.dart        # Static offline topics & quiz questions
├── services/
│   └── local_storage_service.dart  # SharedPreferences wrapper
├── providers/
│   └── app_state.dart          # ChangeNotifier managing auth, bookmarks, progress, theme
├── screens/
│   ├── auth_screen.dart
│   ├── main_shell.dart
│   ├── dashboard_screen.dart
│   ├── education_screen.dart
│   ├── topic_detail_screen.dart
│   ├── search_screen.dart
│   ├── quiz_screen.dart
│   ├── bookmarks_screen.dart
│   ├── progress_screen.dart
│   └── profile_screen.dart
└── widgets/
    └── topic_card.dart         # Reusable topic card with bookmark toggle
```

## 4. Local Storage & Offline Operation
- **Package**: `shared_preferences` (already in `pubspec.yaml`; no extra DB or network packages).
- **Stored Keys**:
  - `user_name`, `user_email`, `user_password`, `is_logged_in`
  - `bookmarked_ids` (list of topic IDs)
  - `completed_topic_ids` (list of topic IDs)
  - `quiz_best_score`, `quiz_attempts`
  - `is_dark_mode`
- **Offline Operation**: All educational content and quiz questions live in `lib/data/refund_data.dart`. Zero network calls, zero Firebase/backend dependencies.

## 5. Testing & Verification
- Static analysis: `flutter analyze` (0 errors).
- Unit & widget tests (`Source-Code/test/`):
  - `LocalStorageService` / `AppState` tests (login, register, bookmark toggle, progress tracking, quiz scoring).
  - Widget smoke tests for `AuthScreen`, `MainShell`, `DashboardScreen`, `QuizScreen`, and `ProfileScreen`.
- Release build verification: `flutter build apk --release` → `apk/refundia-1.0.0.apk`.
