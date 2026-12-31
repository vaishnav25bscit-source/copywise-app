import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import '../models/copy_history_entry.dart';
import '../models/local_account.dart';
import '../models/snippet.dart';
import '../models/snippet_category.dart';
import '../models/user_profile.dart';
import '../services/auth_service.dart';
import '../services/clipboard_service.dart';
import '../services/learning_data.dart';
import '../services/local_json_store.dart';
import '../services/storage_service.dart';

class CopyWiseController extends ChangeNotifier {
  CopyWiseController({
    StorageService? storage,
    ClipboardService? clipboard,
    LocalJsonStore? jsonStore,
    AuthService? authService,
  })  : _storage = storage ?? StorageService(),
        _clipboard = clipboard ?? const ClipboardService(),
        _jsonStore = jsonStore ?? const LocalJsonStore(),
        _authService = authService ?? AuthService();

  static const int maxHistoryEntries = 50;
  static const double minFontScale = 0.85;
  static const double maxFontScale = 1.4;

  final StorageService _storage;
  final ClipboardService _clipboard;
  final LocalJsonStore _jsonStore;
  final AuthService _authService;

  LocalAccount? _activeAccount;
  List<LocalAccount> _savedAccounts = [];
  bool _isGuestMode = false;
  UserProfile _userProfile = UserProfile.defaults();
  List<LearnLesson> _lessons = kLearnLessons;
  List<QuizQuestion> _quizQuestions = kQuizQuestions;
  List<Snippet> _snippets = [];
  List<CopyHistoryEntry> _history = [];
  Set<String> _bookmarkedLessonIds = {};
  Set<String> _completedLessonIds = {};
  String? _lastReadLessonId;
  Map<String, int> _missedConceptCounts = {};
  Set<String> _checkedChecklistIds = {};
  int _bestQuizScore = 0;
  int _lastQuizScore = 0;
  int _totalQuizScore = 0;
  int _quizAttempts = 0;
  int _studyStreakDays = 0;
  String _lastStudyDate = '';
  ThemeMode _themeMode = ThemeMode.system;
  double _fontScale = 1.0;
  bool _isLoaded = false;

  String _searchQuery = '';
  String _selectedLessonTopic = 'All';
  String _selectedStatusTag = 'All';
  SnippetCategory? _selectedCategory;

  bool get isLoaded => _isLoaded;
  LocalAccount? get activeAccount => _activeAccount;
  List<LocalAccount> get savedAccounts => List.unmodifiable(_savedAccounts);
  bool get isGuestMode => _isGuestMode && _activeAccount == null;
  UserProfile get userProfile => _userProfile;
  List<LearnLesson> get lessons => List.unmodifiable(_lessons);
  List<QuizQuestion> get quizQuestions => List.unmodifiable(_quizQuestions);
  int get bestQuizScore => _bestQuizScore;
  int get lastQuizScore => _lastQuizScore;
  int get quizAttempts => _quizAttempts;
  int get studyStreakDays => _studyStreakDays;

  int get averageQuizScorePercent {
    if (_quizAttempts == 0 || _quizQuestions.isEmpty) return 0;
    final avgRaw = _totalQuizScore / _quizAttempts;
    return ((avgRaw / _quizQuestions.length) * 100).round().clamp(0, 100);
  }

  int get savedBookmarksCount =>
      _bookmarkedLessonIds.length + pinnedSnippets.length;
  ThemeMode get themeMode => _themeMode;
  double get fontScale => _fontScale;
  String get searchQuery => _searchQuery;
  String get selectedLessonTopic => _selectedLessonTopic;
  String get selectedStatusTag => _selectedStatusTag;
  SnippetCategory? get selectedCategory => _selectedCategory;

  List<String> get lessonTopics {
    final seen = <String>{'All'};
    for (final lesson in _lessons) {
      seen.add(lesson.category);
    }
    return seen.toList(growable: false);
  }

  List<LearnLesson> get filteredLessons {
    final query = _searchQuery.trim().toLowerCase();
    return _lessons.where((lesson) {
      final matchesTopic = _selectedLessonTopic == 'All' ||
          lesson.category == _selectedLessonTopic;
      final matchesQuery = query.isEmpty ||
          lesson.title.toLowerCase().contains(query) ||
          lesson.category.toLowerCase().contains(query) ||
          lesson.summary.toLowerCase().contains(query) ||
          lesson.body.toLowerCase().contains(query);
      return matchesTopic && matchesQuery;
    }).toList(growable: false);
  }
  Set<String> get bookmarkedLessonIds => Set.unmodifiable(_bookmarkedLessonIds);
  Set<String> get completedLessonIds => Set.unmodifiable(_completedLessonIds);
  Set<String> get checkedChecklistIds => Set.unmodifiable(_checkedChecklistIds);

  LearnLesson? get lastReadLesson {
    if (_lessons.isEmpty) return null;
    if (_lastReadLessonId != null) {
      for (final lesson in _lessons) {
        if (lesson.id == _lastReadLessonId) return lesson;
      }
    }
    return null;
  }

  QuizQuestion? get topMissedQuizQuestion {
    if (_missedConceptCounts.isEmpty || _quizQuestions.isEmpty) return null;
    String? topId;
    var topCount = 0;
    _missedConceptCounts.forEach((id, count) {
      if (count > topCount) {
        topId = id;
        topCount = count;
      }
    });
    if (topId == null) return null;
    for (final q in _quizQuestions) {
      if (q.id == topId) return q;
    }
    return null;
  }

  int get topMissedCount {
    final top = topMissedQuizQuestion;
    if (top == null) return 0;
    return _missedConceptCounts[top.id] ?? 0;
  }

  String get studentDisplayName {
    final accountName = _activeAccount?.displayName.trim() ?? '';
    if (accountName.isNotEmpty) return accountName;
    final profileName = _userProfile.displayName.trim();
    if (profileName.isNotEmpty) return profileName;
    return 'CopyWise Learner';
  }

  String get studentInitials {
    final parts = studentDisplayName
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return 'CW';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }

  int get completedLessonsCount =>
      _lessons.where((l) => _completedLessonIds.contains(l.id)).length;

  /// Overall copyright course progress (lessons completed + quiz attempted).
  double get courseProgress {
    final totalUnits = _lessons.length + 1;
    if (totalUnits <= 0) return 0;
    final completedUnits =
        completedLessonsCount + (_quizAttempts > 0 ? 1 : 0);
    return (completedUnits / totalUnits).clamp(0.0, 1.0);
  }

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
      final matchesStatus = _selectedStatusTag == 'All' ||
          snippet.title.toUpperCase().contains('[$_selectedStatusTag]') ||
          snippet.content.toUpperCase().contains('STATUS: $_selectedStatusTag');
      final matchesQuery = query.isEmpty ||
          snippet.title.toLowerCase().contains(query) ||
          snippet.content.toLowerCase().contains(query) ||
          snippet.category.label.toLowerCase().contains(query);
      return matchesCategory && matchesStatus && matchesQuery;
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
    _savedAccounts = await _authService.loadAccounts();
    _activeAccount = await _authService.loadActiveAccount();
    _isGuestMode = await _storage.loadGuestMode();
    _userProfile = await _storage.loadUserProfile();
    _lessons = await _jsonStore.loadLessons();
    _quizQuestions = await _jsonStore.loadQuizQuestions();
    _snippets = await _storage.loadSnippets();
    _history = await _storage.loadHistory();
    _bookmarkedLessonIds = await _storage.loadBookmarkedLessons();
    _completedLessonIds = await _storage.loadCompletedLessons();
    _lastReadLessonId = await _storage.loadLastReadLessonId();
    _missedConceptCounts = await _storage.loadMissedConcepts();
    _checkedChecklistIds = await _storage.loadChecklistItems();
    final quizStats = await _storage.loadQuizStats();
    _bestQuizScore = quizStats['bestScore'] ?? 0;
    _lastQuizScore = quizStats['lastScore'] ?? 0;
    _totalQuizScore = quizStats['totalScore'] ?? 0;
    _quizAttempts = quizStats['attempts'] ?? 0;
    final streak = await _storage.loadStudyStreak();
    _studyStreakDays = (streak['days'] as int?) ?? 0;
    _lastStudyDate = (streak['lastStudyDate'] as String?) ?? '';
    _themeMode = await _storage.loadThemeMode();
    _fontScale = await _storage.loadFontScale();
    _isLoaded = true;
    notifyListeners();
  }

  Future<AuthResult> signUp({
    required String displayName,
    required String email,
    required String password,
  }) async {
    final result = await _authService.signUp(
      displayName: displayName,
      email: email,
      password: password,
    );
    if (result.isSuccess && result.account != null) {
      _activeAccount = result.account;
      _savedAccounts = await _authService.loadAccounts();
      _isGuestMode = false;
      _userProfile = _userProfile.copyWith(
        displayName: result.account!.displayName,
        updatedAt: DateTime.now(),
      );
      await _storage.saveGuestMode(false);
      await _storage.saveUserProfile(_userProfile);
      notifyListeners();
    }
    return result;
  }

  Future<AuthResult> signIn({
    required String email,
    required String password,
  }) async {
    final result = await _authService.signIn(email: email, password: password);
    if (result.isSuccess && result.account != null) {
      _activeAccount = result.account;
      _savedAccounts = await _authService.loadAccounts();
      _isGuestMode = false;
      _userProfile = _userProfile.copyWith(
        displayName: result.account!.displayName,
        updatedAt: DateTime.now(),
      );
      await _storage.saveGuestMode(false);
      await _storage.saveUserProfile(_userProfile);
      notifyListeners();
    }
    return result;
  }

  Future<AuthResult> switchAccount(String email) async {
    final result = await _authService.switchAccount(email);
    if (result.isSuccess && result.account != null) {
      _activeAccount = result.account;
      _isGuestMode = false;
      _userProfile = _userProfile.copyWith(
        displayName: result.account!.displayName,
        updatedAt: DateTime.now(),
      );
      await _storage.saveGuestMode(false);
      await _storage.saveUserProfile(_userProfile);
      notifyListeners();
    }
    return result;
  }

  Future<void> continueAsGuest() async {
    await _authService.signOut();
    _activeAccount = null;
    _isGuestMode = true;
    await _storage.saveGuestMode(true);
    notifyListeners();
  }

  Future<void> signOut() async {
    await _authService.signOut();
    _activeAccount = null;
    _isGuestMode = false;
    await _storage.saveGuestMode(false);
    notifyListeners();
  }

  Future<void> updateUserProfile({
    required String displayName,
    required String role,
    required String goal,
  }) async {
    _userProfile = _userProfile.copyWith(
      displayName: displayName.trim().isEmpty ? 'CopyWise Learner' : displayName.trim(),
      role: role.trim().isEmpty ? 'Student & Builder' : role.trim(),
      goal: goal.trim(),
      updatedAt: DateTime.now(),
    );
    notifyListeners();
    await _storage.saveUserProfile(_userProfile);
  }

  Future<void> recordQuizResult(int score) async {
    _lastQuizScore = score;
    _totalQuizScore += score;
    if (score > _bestQuizScore) _bestQuizScore = score;
    _quizAttempts += 1;
    await _bumpStudyStreak();
    notifyListeners();
    await _storage.saveQuizStats(
      bestScore: _bestQuizScore,
      lastScore: _lastQuizScore,
      totalScore: _totalQuizScore,
      attempts: _quizAttempts,
    );
  }

  String _dateKey(DateTime dt) =>
      '${dt.year.toString().padLeft(4, '0')}-'
      '${dt.month.toString().padLeft(2, '0')}-'
      '${dt.day.toString().padLeft(2, '0')}';

  Future<void> _bumpStudyStreak() async {
    final today = DateTime.now();
    final todayKey = _dateKey(today);
    if (_lastStudyDate == todayKey) return;
    final yesterdayKey = _dateKey(today.subtract(const Duration(days: 1)));
    _studyStreakDays = _lastStudyDate == yesterdayKey ? _studyStreakDays + 1 : 1;
    _lastStudyDate = todayKey;
    await _storage.saveStudyStreak(
      days: _studyStreakDays,
      lastStudyDate: _lastStudyDate,
    );
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setSelectedLessonTopic(String topic) {
    _selectedLessonTopic = topic;
    notifyListeners();
  }

  void setSelectedStatusTag(String tag) {
    _selectedStatusTag = tag;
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

  bool isLessonCompleted(String lessonId) =>
      _completedLessonIds.contains(lessonId);

  Future<void> markLessonRead(String lessonId) async {
    if (_lastReadLessonId == lessonId) return;
    _lastReadLessonId = lessonId;
    notifyListeners();
    await _storage.saveLastReadLessonId(lessonId);
  }

  Future<void> recordMissedQuizQuestion(String questionId) async {
    final next = Map<String, int>.from(_missedConceptCounts);
    next[questionId] = (next[questionId] ?? 0) + 1;
    _missedConceptCounts = next;
    notifyListeners();
    await _storage.saveMissedConcepts(_missedConceptCounts);
  }

  Future<void> toggleChecklistItem(String itemId) async {
    final next = Set<String>.from(_checkedChecklistIds);
    if (!next.add(itemId)) {
      next.remove(itemId);
    }
    _checkedChecklistIds = next;
    notifyListeners();
    await _storage.saveChecklistItems(_checkedChecklistIds);
  }

  Future<void> resetChecklist() async {
    _checkedChecklistIds = {};
    notifyListeners();
    await _storage.saveChecklistItems(_checkedChecklistIds);
  }

  Future<void> toggleLessonCompleted(String lessonId) async {
    final next = Set<String>.from(_completedLessonIds);
    final added = next.add(lessonId);
    if (!added) {
      next.remove(lessonId);
    } else {
      _lastReadLessonId = lessonId;
      await _storage.saveLastReadLessonId(lessonId);
      await _bumpStudyStreak();
    }
    _completedLessonIds = next;
    notifyListeners();
    await _storage.saveCompletedLessons(_completedLessonIds);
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
    final loaded = await _jsonStore.loadExamples();
    final toAdd = loaded.where((s) => !existingIds.contains(s.id)).toList();
    if (toAdd.isEmpty) return;
    _snippets = [...toAdd, ..._snippets];
    notifyListeners();
    await _storage.saveSnippets(_snippets);
  }

  String exportSnippetsAsJson() {
    const encoder = JsonEncoder.withIndent('  ');
    return encoder.convert({
      'exportedAt': DateTime.now().toIso8601String(),
      'offlineOnly': true,
      'userProfile': _userProfile.toMap(),
      'lessons': _lessons.map((l) => l.toMap()).toList(),
      'bookmarkedLessonIds': _bookmarkedLessonIds.toList(),
      'completedLessonIds': _completedLessonIds.toList(),
      'lastReadLessonId': _lastReadLessonId,
      'missedConceptCounts': _missedConceptCounts,
      'checkedChecklistIds': _checkedChecklistIds.toList(),
      'studyStreakDays': _studyStreakDays,
      'lastStudyDate': _lastStudyDate,
      'examples': _snippets.map((s) => s.toMap()).toList(),
      'quiz': {
        'bestScore': _bestQuizScore,
        'lastScore': _lastQuizScore,
        'totalScore': _totalQuizScore,
        'attempts': _quizAttempts,
        'questions': _quizQuestions.map((q) => q.toMap()).toList(),
      },
      'history': _history.map((h) => h.toMap()).toList(),
    });
  }

  /// Imports a previously exported local JSON backup. Returns null on success,
  /// or an error message if the JSON is invalid.
  Future<String?> importBackupFromJson(String rawJson) async {
    try {
      final decoded = jsonDecode(rawJson.trim());
      if (decoded is! Map<String, dynamic>) {
        return 'Backup JSON must be an object exported by CopyWise.';
      }

      if (decoded['userProfile'] is Map<String, dynamic>) {
        _userProfile = UserProfile.fromMap(decoded['userProfile'] as Map<String, dynamic>);
        await _storage.saveUserProfile(_userProfile);
      }

      if (decoded['examples'] is List) {
        final imported = <Snippet>[];
        for (final item in decoded['examples'] as List) {
          if (item is Map<String, dynamic>) {
            imported.add(Snippet.fromMap(item));
          }
        }
        _snippets = imported;
        await _storage.saveSnippets(_snippets);
      }

      if (decoded['bookmarkedLessonIds'] is List) {
        _bookmarkedLessonIds = (decoded['bookmarkedLessonIds'] as List)
            .map((e) => e.toString())
            .toSet();
        await _storage.saveBookmarkedLessons(_bookmarkedLessonIds);
      }

      if (decoded['completedLessonIds'] is List) {
        _completedLessonIds = (decoded['completedLessonIds'] as List)
            .map((e) => e.toString())
            .toSet();
        await _storage.saveCompletedLessons(_completedLessonIds);
      }

      if (decoded['checkedChecklistIds'] is List) {
        _checkedChecklistIds = (decoded['checkedChecklistIds'] as List)
            .map((e) => e.toString())
            .toSet();
        await _storage.saveChecklistItems(_checkedChecklistIds);
      }

      if (decoded['quiz'] is Map<String, dynamic>) {
        final quizMap = decoded['quiz'] as Map<String, dynamic>;
        _bestQuizScore = (quizMap['bestScore'] as num?)?.toInt() ?? _bestQuizScore;
        _lastQuizScore = (quizMap['lastScore'] as num?)?.toInt() ?? _lastQuizScore;
        _totalQuizScore = (quizMap['totalScore'] as num?)?.toInt() ?? _totalQuizScore;
        _quizAttempts = (quizMap['attempts'] as num?)?.toInt() ?? _quizAttempts;
        await _storage.saveQuizStats(
          bestScore: _bestQuizScore,
          lastScore: _lastQuizScore,
          totalScore: _totalQuizScore,
          attempts: _quizAttempts,
        );
      }

      if (decoded['missedConceptCounts'] is Map<String, dynamic>) {
        _missedConceptCounts = (decoded['missedConceptCounts'] as Map<String, dynamic>)
            .map((k, v) => MapEntry(k, (v as num).toInt()));
        await _storage.saveMissedConcepts(_missedConceptCounts);
      }

      if (decoded['lastReadLessonId'] is String) {
        _lastReadLessonId = decoded['lastReadLessonId'] as String;
        await _storage.saveLastReadLessonId(_lastReadLessonId!);
      }

      notifyListeners();
      return null;
    } catch (_) {
      return 'Could not parse JSON. Paste a valid CopyWise backup.';
    }
  }

  Future<void> resetCurrentProfileProgress() async {
    _bookmarkedLessonIds = {};
    _completedLessonIds = {};
    _checkedChecklistIds = {};
    _lastReadLessonId = null;
    _missedConceptCounts = {};
    _bestQuizScore = 0;
    _lastQuizScore = 0;
    _totalQuizScore = 0;
    _quizAttempts = 0;
    _studyStreakDays = 0;
    _lastStudyDate = '';

    await _storage.saveBookmarkedLessons(_bookmarkedLessonIds);
    await _storage.saveCompletedLessons(_completedLessonIds);
    await _storage.saveChecklistItems(_checkedChecklistIds);
    await _storage.saveMissedConcepts(_missedConceptCounts);
    await _storage.saveQuizStats(
      bestScore: 0,
      lastScore: 0,
      totalScore: 0,
      attempts: 0,
    );
    await _storage.saveStudyStreak(days: 0, lastStudyDate: '');
    notifyListeners();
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
