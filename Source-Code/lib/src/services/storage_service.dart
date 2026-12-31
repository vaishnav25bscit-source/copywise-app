import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/copy_history_entry.dart';
import '../models/snippet.dart';
import 'seed_data.dart';

class StorageService {
  static const _snippetsKey = 'copywise_snippets_v1';
  static const _historyKey = 'copywise_history_v1';
  static const _themeKey = 'copywise_theme_mode_v1';
  static const _fontScaleKey = 'copywise_font_scale_v1';
  static const _bookmarksKey = 'copywise_bookmarked_lessons_v1';

  Future<List<Snippet>> loadSnippets() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_snippetsKey);
    if (raw == null) {
      final seeded = buildSeedSnippets();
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
}
