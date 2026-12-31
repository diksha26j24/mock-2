import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Central offline state for Refundia, backed by SharedPreferences.
class AppState extends ChangeNotifier {
  static const _kLoggedIn = 'is_logged_in';
  static const _kUserName = 'user_name';
  static const _kUserEmail = 'user_email';
  static const _kUserPassword = 'user_password';
  static const _kDarkMode = 'is_dark_mode';
  static const _kBookmarks = 'bookmarked_ids';
  static const _kCompleted = 'completed_topic_ids';
  static const _kQuizBest = 'quiz_best_score';
  static const _kQuizAttempts = 'quiz_attempts';

  bool _initialized = false;
  bool _isLoggedIn = false;
  bool _isDarkMode = false;
  String _userName = 'Guest Learner';
  String _userEmail = '';
  Set<String> _bookmarkedIds = {};
  Set<String> _completedTopicIds = {};
  int _quizBestScore = 0;
  int _quizAttempts = 0;

  bool get initialized => _initialized;
  bool get isLoggedIn => _isLoggedIn;
  bool get isDarkMode => _isDarkMode;
  String get userName => _userName;
  String get userEmail => _userEmail;
  Set<String> get bookmarkedIds => Set.unmodifiable(_bookmarkedIds);
  Set<String> get completedTopicIds => Set.unmodifiable(_completedTopicIds);
  int get quizBestScore => _quizBestScore;
  int get quizAttempts => _quizAttempts;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool(_kLoggedIn) ?? false;
    _isDarkMode = prefs.getBool(_kDarkMode) ?? false;
    _userName = prefs.getString(_kUserName) ?? 'Guest Learner';
    _userEmail = prefs.getString(_kUserEmail) ?? '';
    _bookmarkedIds = (prefs.getStringList(_kBookmarks) ?? []).toSet();
    _completedTopicIds = (prefs.getStringList(_kCompleted) ?? []).toSet();
    _quizBestScore = prefs.getInt(_kQuizBest) ?? 0;
    _quizAttempts = prefs.getInt(_kQuizAttempts) ?? 0;
    _initialized = true;
    notifyListeners();
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kUserName, name.trim());
    await prefs.setString(_kUserEmail, email.trim().toLowerCase());
    await prefs.setString(_kUserPassword, password);
    await prefs.setBool(_kLoggedIn, true);
    _userName = name.trim();
    _userEmail = email.trim().toLowerCase();
    _isLoggedIn = true;
    notifyListeners();
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final savedEmail = prefs.getString(_kUserEmail);
    final savedPassword = prefs.getString(_kUserPassword);
    if (savedEmail == email.trim().toLowerCase() && savedPassword == password) {
      await prefs.setBool(_kLoggedIn, true);
      _isLoggedIn = true;
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kLoggedIn, false);
    _isLoggedIn = false;
    notifyListeners();
  }

  Future<void> updateUserName(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kUserName, trimmed);
    _userName = trimmed;
    notifyListeners();
  }

  Future<void> toggleDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    _isDarkMode = !_isDarkMode;
    await prefs.setBool(_kDarkMode, _isDarkMode);
    notifyListeners();
  }

  Future<void> toggleBookmark(String topicId) async {
    final prefs = await SharedPreferences.getInstance();
    if (_bookmarkedIds.contains(topicId)) {
      _bookmarkedIds.remove(topicId);
    } else {
      _bookmarkedIds.add(topicId);
    }
    await prefs.setStringList(_kBookmarks, _bookmarkedIds.toList());
    notifyListeners();
  }

  Future<void> markTopicCompleted(String topicId) async {
    if (_completedTopicIds.contains(topicId)) return;
    final prefs = await SharedPreferences.getInstance();
    _completedTopicIds.add(topicId);
    await prefs.setStringList(_kCompleted, _completedTopicIds.toList());
    notifyListeners();
  }

  Future<void> recordQuizScore(int score) async {
    final prefs = await SharedPreferences.getInstance();
    _quizAttempts += 1;
    if (score > _quizBestScore) {
      _quizBestScore = score;
    }
    await prefs.setInt(_kQuizAttempts, _quizAttempts);
    await prefs.setInt(_kQuizBest, _quizBestScore);
    notifyListeners();
  }

  Future<void> resetProgress() async {
    final prefs = await SharedPreferences.getInstance();
    _bookmarkedIds.clear();
    _completedTopicIds.clear();
    _quizBestScore = 0;
    _quizAttempts = 0;
    await prefs.remove(_kBookmarks);
    await prefs.remove(_kCompleted);
    await prefs.remove(_kQuizBest);
    await prefs.remove(_kQuizAttempts);
    notifyListeners();
  }
}
