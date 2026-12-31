import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/copy_history_entry.dart';
import '../models/snippet.dart';
import '../models/user_profile.dart';
import 'local_json_store.dart';

class StorageService {
  StorageService({LocalJsonStore? jsonStore})
      : _jsonStore = jsonStore ?? const LocalJsonStore();

  final LocalJsonStore _jsonStore;

  static const _profileKey = 'copywise_user_profile_v1';
  static const _snippetsKey = 'copywise_snippets_v1';
  static const _historyKey = 'copywise_history_v1';
  static const _themeKey = 'copywise_theme_mode_v1';
  static const _fontScaleKey = 'copywise_font_scale_v1';
  static const _bookmarksKey = 'copywise_bookmarked_lessons_v1';
  static const _completedLessonsKey = 'copywise_completed_lessons_v1';
  static const _lastLessonKey = 'copywise_last_read_lesson_v1';
  static const _quizStatsKey = 'copywise_quiz_stats_v1';
  static const _missedConceptsKey = 'copywise_missed_concepts_v1';
  static const _checklistKey = 'copywise_presubmission_checklist_v1';
  static const _studyStreakKey = 'copywise_study_streak_v1';
  static const _guestModeKey = 'copywise_guest_mode_v1';

  Future<UserProfile> loadUserProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_profileKey);
    if (raw != null) {
      try {
        return UserProfile.fromJson(raw);
      } catch (_) {
        // Fall back to bundled JSON profile.
      }
    }
    final defaultProfile = await _jsonStore.loadDefaultProfile();
    await saveUserProfile(defaultProfile);
    return defaultProfile;
  }

  Future<void> saveUserProfile(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_profileKey, profile.toJson());
  }

  Future<List<Snippet>> loadSnippets() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_snippetsKey);
    if (raw == null) {
      final seeded = await _jsonStore.loadExamples();
      await saveSnippets(seeded);
      return seeded;
    }
    final items = <Snippet>[];
    for (final entry in raw) {
      try {
        items.add(Snippet.fromJson(entry));
      } catch (_) {
        // Skip malformed stored entries gracefully.
      }
    }
    return items;
  }

  Future<void> saveSnippets(List<Snippet> snippets) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _snippetsKey,
      snippets.map((snippet) => snippet.toJson()).toList(growable: false),
    );
  }

  Future<List<CopyHistoryEntry>> loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_historyKey) ?? const [];
    final items = <CopyHistoryEntry>[];
    for (final entry in raw) {
      try {
        items.add(CopyHistoryEntry.fromJson(entry));
      } catch (_) {
        // Skip malformed stored entries gracefully.
      }
    }
    return items;
  }

  Future<void> saveHistory(List<CopyHistoryEntry> history) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _historyKey,
      history.map((entry) => entry.toJson()).toList(growable: false),
    );
  }

  Future<ThemeMode> loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getString(_themeKey);
    return switch (value) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, mode.name);
  }

  Future<double> loadFontScale() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getDouble(_fontScaleKey) ?? 1.0;
    return value.clamp(0.85, 1.4).toDouble();
  }

  Future<void> saveFontScale(double scale) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_fontScaleKey, scale.clamp(0.85, 1.4).toDouble());
  }

  Future<Set<String>> loadBookmarkedLessons() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_bookmarksKey) ?? const []).toSet();
  }

  Future<void> saveBookmarkedLessons(Set<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_bookmarksKey, ids.toList(growable: false));
  }

  Future<Set<String>> loadCompletedLessons() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_completedLessonsKey) ?? const []).toSet();
  }

  Future<void> saveCompletedLessons(Set<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_completedLessonsKey, ids.toList(growable: false));
  }

  Future<String?> loadLastReadLessonId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_lastLessonKey);
  }

  Future<void> saveLastReadLessonId(String lessonId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_lastLessonKey, lessonId);
  }

  Future<Map<String, int>> loadMissedConcepts() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_missedConceptsKey);
    if (raw == null) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map((key, value) => MapEntry(key, (value as num).toInt()));
    } catch (_) {
      return {};
    }
  }

  Future<void> saveMissedConcepts(Map<String, int> counts) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_missedConceptsKey, jsonEncode(counts));
  }

  Future<Set<String>> loadChecklistItems() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_checklistKey) ?? const []).toSet();
  }

  Future<void> saveChecklistItems(Set<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_checklistKey, ids.toList(growable: false));
  }

  Future<Map<String, int>> loadQuizStats() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_quizStatsKey);
    if (raw == null) {
      return {'bestScore': 0, 'lastScore': 0, 'totalScore': 0, 'attempts': 0};
    }
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return {
        'bestScore': (decoded['bestScore'] as num?)?.toInt() ?? 0,
        'lastScore': (decoded['lastScore'] as num?)?.toInt() ?? 0,
        'totalScore': (decoded['totalScore'] as num?)?.toInt() ?? 0,
        'attempts': (decoded['attempts'] as num?)?.toInt() ?? 0,
      };
    } catch (_) {
      return {'bestScore': 0, 'lastScore': 0, 'totalScore': 0, 'attempts': 0};
    }
  }

  Future<void> saveQuizStats({
    required int bestScore,
    required int lastScore,
    required int totalScore,
    required int attempts,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _quizStatsKey,
      jsonEncode({
        'bestScore': bestScore,
        'lastScore': lastScore,
        'totalScore': totalScore,
        'attempts': attempts,
      }),
    );
  }

  Future<Map<String, dynamic>> loadStudyStreak() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_studyStreakKey);
    if (raw == null) {
      return {'days': 0, 'lastStudyDate': ''};
    }
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return {
        'days': (decoded['days'] as num?)?.toInt() ?? 0,
        'lastStudyDate': decoded['lastStudyDate'] as String? ?? '',
      };
    } catch (_) {
      return {'days': 0, 'lastStudyDate': ''};
    }
  }

  Future<void> saveStudyStreak({
    required int days,
    required String lastStudyDate,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _studyStreakKey,
      jsonEncode({'days': days, 'lastStudyDate': lastStudyDate}),
    );
  }

  Future<bool> loadGuestMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_guestModeKey) ?? false;
  }

  Future<void> saveGuestMode(bool isGuest) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_guestModeKey, isGuest);
  }
}
