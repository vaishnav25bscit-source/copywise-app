import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import '../models/copy_history_entry.dart';
import '../models/snippet.dart';
import '../models/snippet_category.dart';
import '../services/clipboard_service.dart';
import '../services/seed_data.dart';
import '../services/storage_service.dart';

class CopyWiseController extends ChangeNotifier {
  CopyWiseController({
    StorageService? storage,
    ClipboardService? clipboard,
  })  : _storage = storage ?? StorageService(),
        _clipboard = clipboard ?? const ClipboardService();

  static const int maxHistoryEntries = 50;
  static const double minFontScale = 0.85;
  static const double maxFontScale = 1.4;

  final StorageService _storage;
  final ClipboardService _clipboard;

  List<Snippet> _snippets = [];
  List<CopyHistoryEntry> _history = [];
  Set<String> _bookmarkedLessonIds = {};
  ThemeMode _themeMode = ThemeMode.system;
  double _fontScale = 1.0;
  bool _isLoaded = false;

  String _searchQuery = '';
  SnippetCategory? _selectedCategory;

  bool get isLoaded => _isLoaded;
  ThemeMode get themeMode => _themeMode;
  double get fontScale => _fontScale;
  String get searchQuery => _searchQuery;
  SnippetCategory? get selectedCategory => _selectedCategory;
  Set<String> get bookmarkedLessonIds => Set.unmodifiable(_bookmarkedLessonIds);

  List<Snippet> get allSnippets => List.unmodifiable(_snippets);
  List<CopyHistoryEntry> get history => List.unmodifiable(_history);

  List<Snippet> get pinnedSnippets =>
      _snippets.where((s) => s.isPinned).toList(growable: false);

  List<Snippet> get recentSnippets {
    final sorted = List<Snippet>.from(_snippets)
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return sorted;
  }

  List<Snippet> get filteredSnippets {
    final query = _searchQuery.trim().toLowerCase();
    final filtered = _snippets.where((snippet) {
      final matchesCategory =
          _selectedCategory == null || snippet.category == _selectedCategory;
      final matchesQuery = query.isEmpty ||
          snippet.title.toLowerCase().contains(query) ||
          snippet.content.toLowerCase().contains(query) ||
          snippet.category.label.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();

    filtered.sort((a, b) {
      if (a.isPinned != b.isPinned) return a.isPinned ? -1 : 1;
      return b.updatedAt.compareTo(a.updatedAt);
    });
    return filtered;
  }

  int get totalCopies =>
      _snippets.fold<int>(0, (sum, snippet) => sum + snippet.copyCount);

  Future<void> load() async {
    _snippets = await _storage.loadSnippets();
    _history = await _storage.loadHistory();
    _bookmarkedLessonIds = await _storage.loadBookmarkedLessons();
    _themeMode = await _storage.loadThemeMode();
    _fontScale = await _storage.loadFontScale();
    _isLoaded = true;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setSelectedCategory(SnippetCategory? category) {
    _selectedCategory = category;
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    notifyListeners();
    await _storage.saveThemeMode(mode);
  }

  Future<void> toggleLightDark() async {
    final next = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    await setThemeMode(next);
  }

  Future<void> setFontScale(double scale) async {
    _fontScale = scale.clamp(minFontScale, maxFontScale).toDouble();
    notifyListeners();
    await _storage.saveFontScale(_fontScale);
  }

  bool isLessonBookmarked(String lessonId) =>
      _bookmarkedLessonIds.contains(lessonId);

  Future<void> toggleLessonBookmark(String lessonId) async {
    final next = Set<String>.from(_bookmarkedLessonIds);
    if (!next.add(lessonId)) {
      next.remove(lessonId);
    }
    _bookmarkedLessonIds = next;
    notifyListeners();
    await _storage.saveBookmarkedLessons(_bookmarkedLessonIds);
  }

  Future<Snippet> addSnippet({
    required String title,
    required String content,
    required SnippetCategory category,
    bool isPinned = false,
  }) async {
    final now = DateTime.now();
    final snippet = Snippet(
      id: 'cw-${now.microsecondsSinceEpoch}',
      title: title.trim(),
      content: content.trim(),
      category: category,
      isPinned: isPinned,
      createdAt: now,
      updatedAt: now,
    );
    _snippets = [snippet, ..._snippets];
    notifyListeners();
    await _storage.saveSnippets(_snippets);
    return snippet;
  }

  Future<void> updateSnippet({
    required String id,
    required String title,
    required String content,
    required SnippetCategory category,
    required bool isPinned,
  }) async {
    final index = _snippets.indexWhere((s) => s.id == id);
    if (index == -1) return;
    final updated = _snippets[index].copyWith(
      title: title.trim(),
      content: content.trim(),
      category: category,
      isPinned: isPinned,
      updatedAt: DateTime.now(),
    );
    final next = List<Snippet>.from(_snippets);
    next[index] = updated;
    _snippets = next;
    notifyListeners();
    await _storage.saveSnippets(_snippets);
  }

  Future<void> deleteSnippet(String id) async {
    _snippets = _snippets.where((s) => s.id != id).toList(growable: false);
    notifyListeners();
    await _storage.saveSnippets(_snippets);
  }

  Future<void> togglePin(String id) async {
    final index = _snippets.indexWhere((s) => s.id == id);
    if (index == -1) return;
    final next = List<Snippet>.from(_snippets);
    next[index] = next[index].copyWith(
      isPinned: !next[index].isPinned,
      updatedAt: DateTime.now(),
    );
    _snippets = next;
    notifyListeners();
    await _storage.saveSnippets(_snippets);
  }

  Future<void> copySnippet(Snippet snippet, {String? resolvedContent}) async {
    final text = resolvedContent ?? snippet.content;
    await _clipboard.copyText(text);

    final now = DateTime.now();
    final index = _snippets.indexWhere((s) => s.id == snippet.id);
    if (index != -1) {
      final next = List<Snippet>.from(_snippets);
      next[index] = next[index].copyWith(
        copyCount: next[index].copyCount + 1,
        updatedAt: now,
      );
      _snippets = next;
    }

    await _recordHistory(
      snippetId: snippet.id,
      title: snippet.title,
      content: text,
      copiedAt: now,
    );
    notifyListeners();
    await _storage.saveSnippets(_snippets);
    await _storage.saveHistory(_history);
  }

  Future<void> recopyHistoryEntry(CopyHistoryEntry entry) async {
    await _clipboard.copyText(entry.content);
    await _recordHistory(
      snippetId: entry.snippetId,
      title: entry.title,
      content: entry.content,
      copiedAt: DateTime.now(),
    );
    notifyListeners();
    await _storage.saveHistory(_history);
  }

  Future<String?> readClipboardText() => _clipboard.readText();

  Future<void> clearHistory() async {
    _history = [];
    notifyListeners();
    await _storage.saveHistory(_history);
  }

  Future<void> restoreStarterSnippets() async {
    final existingIds = _snippets.map((s) => s.id).toSet();
    final toAdd =
        buildSeedSnippets().where((s) => !existingIds.contains(s.id)).toList();
    if (toAdd.isEmpty) return;
    _snippets = [...toAdd, ..._snippets];
    notifyListeners();
    await _storage.saveSnippets(_snippets);
  }

  String exportSnippetsAsJson() {
    final encoder = const JsonEncoder.withIndent('  ');
    return encoder.convert(_snippets.map((s) => s.toMap()).toList());
  }

  Future<void> _recordHistory({
    required String? snippetId,
    required String title,
    required String content,
    required DateTime copiedAt,
  }) async {
    final entry = CopyHistoryEntry(
      id: 'hist-${copiedAt.microsecondsSinceEpoch}',
      snippetId: snippetId,
      title: title,
      content: content,
      copiedAt: copiedAt,
    );
    _history = [entry, ..._history].take(maxHistoryEntries).toList();
  }
}
