import 'package:material_ui/material_ui.dart';

import 'models/copy_history_entry.dart';
import 'models/snippet.dart';
import 'providers/copywise_controller.dart';
import 'screens/bookmarks_screen.dart';
import 'screens/history_screen.dart';
import 'screens/home_screen.dart';
import 'screens/learn_screen.dart';
import 'screens/library_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/snippet_editor_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/checklist_sheet.dart';
import 'widgets/citation_help_sheet.dart';
import 'widgets/template_fill_sheet.dart';

class CopyWiseApp extends StatefulWidget {
  const CopyWiseApp({super.key, this.controller});

  final CopyWiseController? controller;

  @override
  State<CopyWiseApp> createState() => _CopyWiseAppState();
}

class _CopyWiseAppState extends State<CopyWiseApp> {
  late final CopyWiseController _controller;
  late final bool _ownsController;
  late final TextEditingController _searchController;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? CopyWiseController();
    _searchController = TextEditingController(text: _controller.searchQuery);
    if (!_controller.isLoaded) {
      _controller.load();
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  Future<void> _openEditor(
    BuildContext context, {
    Snippet? existing,
    String? initialContent,
  }) async {
    final result = await Navigator.of(context).push<SnippetEditorResult>(
      MaterialPageRoute(
        builder: (_) => SnippetEditorScreen(
          existing: existing,
          initialContent: initialContent,
        ),
      ),
    );
    if (result == null) return;
    if (existing == null) {
      await _controller.addSnippet(
        title: result.title,
        content: result.content,
        category: result.category,
        isPinned: result.isPinned,
      );
      if (context.mounted) _showSnack(context, 'Saved "${result.title}"');
    } else {
      await _controller.updateSnippet(
        id: existing.id,
        title: result.title,
        content: result.content,
        category: result.category,
        isPinned: result.isPinned,
      );
      if (context.mounted) _showSnack(context, 'Updated "${result.title}"');
    }
  }

  Future<void> _openHistory(BuildContext context) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (routeContext) => Scaffold(
          appBar: AppBar(title: const Text('Copy History')),
          body: ListenableBuilder(
            listenable: _controller,
            builder: (_, __) => HistoryScreen(
              controller: _controller,
              onRecopy: (entry) => _recopyEntry(routeContext, entry),
              onClearHistory: () async {
                await _controller.clearHistory();
                if (routeContext.mounted) {
                  _showSnack(routeContext, 'Cleared copy history');
                }
              },
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openSettings(BuildContext context) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (routeContext) => Scaffold(
          appBar: AppBar(title: const Text('Settings')),
          body: ListenableBuilder(
            listenable: _controller,
            builder: (_, __) => SettingsScreen(
              controller: _controller,
              onExportJson: () => _exportJson(routeContext),
              onRestoreStarters: () async {
                await _controller.restoreStarterSnippets();
                if (routeContext.mounted) {
                  _showSnack(routeContext, 'Restored starter snippets');
                }
              },
              onClearHistory: () async {
                await _controller.clearHistory();
                if (routeContext.mounted) {
                  _showSnack(routeContext, 'Cleared copy history');
                }
              },
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _pasteFromClipboard(BuildContext context) async {
    final text = await _controller.readClipboardText();
    if (!context.mounted) return;
    if (text == null) {
      _showSnack(context, 'Clipboard is empty');
      return;
    }
    await _openEditor(context, initialContent: text);
  }

  Future<void> _copySnippet(BuildContext context, Snippet snippet) async {
    String? resolved;
    if (snippet.hasPlaceholders) {
      resolved = await showTemplateFillSheet(context, snippet);
      if (resolved == null) return;
    }
    await _controller.copySnippet(snippet, resolvedContent: resolved);
    if (context.mounted) _showSnack(context, 'Copied "${snippet.title}"');
  }

  Future<void> _recopyEntry(BuildContext context, CopyHistoryEntry entry) async {
    await _controller.recopyHistoryEntry(entry);
    if (context.mounted) _showSnack(context, 'Copied "${entry.title}"');
  }

  Future<void> _deleteSnippet(BuildContext context, Snippet snippet) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete snippet?'),
        content: Text('Remove "${snippet.title}" from your local library?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await _controller.deleteSnippet(snippet.id);
    if (context.mounted) _showSnack(context, 'Deleted "${snippet.title}"');
  }

  Future<void> _exportJson(BuildContext context) async {
    final json = _controller.exportSnippetsAsJson();
    await _controller.recopyHistoryEntry(
      CopyHistoryEntry(
        id: 'export-${DateTime.now().microsecondsSinceEpoch}',
        title: 'CopyWise JSON Backup',
        content: json,
        copiedAt: DateTime.now(),
      ),
    );
    if (context.mounted) {
      _showSnack(context, 'Copied JSON backup to clipboard');
    }
  }

  void _onSearchChanged(String value) {
    _controller.setSearchQuery(value);
    if (_selectedIndex == 0 && value.trim().isNotEmpty) {
      setState(() => _selectedIndex = 3); // Jump to Reference results
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        return MaterialApp(
          title: 'CopyWise',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: _controller.themeMode,
          builder: (context, child) {
            final media = MediaQuery.of(context);
            return MediaQuery(
              data: media.copyWith(
                textScaler: TextScaler.linear(_controller.fontScale),
              ),
              child: child ?? const SizedBox.shrink(),
            );
          },
          home: Builder(
            builder: (scaffoldContext) {
              final isDark = Theme.of(scaffoldContext).brightness == Brightness.dark;
              final destinations = <Widget>[
                HomeScreen(
                  controller: _controller,
                  onCreateSnippet: () => _openEditor(scaffoldContext),
                  onPasteFromClipboard: () => _pasteFromClipboard(scaffoldContext),
                  onCopySnippet: (snippet) => _copySnippet(scaffoldContext, snippet),
                  onEditSnippet: (snippet) =>
                      _openEditor(scaffoldContext, existing: snippet),
                  onOpenLibrary: () => setState(() => _selectedIndex = 3),
                  onResumeLastLesson: () => setState(() => _selectedIndex = 1),
                  onStartQuickQuiz: () => setState(() => _selectedIndex = 2),
                  onOpenChecklist: () =>
                      showChecklistSheet(scaffoldContext, controller: _controller),
                  onOpenCitationHelp: () => showCitationHelpSheet(scaffoldContext),
                ),
                LearnScreen(controller: _controller),
                QuizScreen(controller: _controller),
                LibraryScreen(
                  controller: _controller,
                  onCreateSnippet: () => _openEditor(scaffoldContext),
                  onCopySnippet: (snippet) => _copySnippet(scaffoldContext, snippet),
                  onEditSnippet: (snippet) =>
                      _openEditor(scaffoldContext, existing: snippet),
                  onDeleteSnippet: (snippet) =>
                      _deleteSnippet(scaffoldContext, snippet),
                ),
                BookmarksScreen(
                  controller: _controller,
                  onCopySnippet: (snippet) => _copySnippet(scaffoldContext, snippet),
                  onEditSnippet: (snippet) =>
                      _openEditor(scaffoldContext, existing: snippet),
                  onOpenReference: () => setState(() => _selectedIndex = 3),
                ),
              ];

              return Scaffold(
                body: SafeArea(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 14, 12, 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                'CopyWise',
                                style: Theme.of(scaffoldContext)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(fontWeight: FontWeight.w800),
                              ),
                            ),
                            IconButton(
                              tooltip: isDark
                                  ? 'Switch to light mode'
                                  : 'Switch to dark mode',
                              onPressed: _controller.toggleLightDark,
                              icon: Icon(
                                isDark
                                    ? Icons.light_mode_outlined
                                    : Icons.dark_mode_outlined,
                              ),
                            ),
                            IconButton(
                              tooltip: 'Copy history',
                              onPressed: () => _openHistory(scaffoldContext),
                              icon: const Icon(Icons.history_outlined),
                            ),
                            IconButton(
                              tooltip: 'Settings',
                              onPressed: () => _openSettings(scaffoldContext),
                              icon: const Icon(Icons.settings_outlined),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                        child: TextField(
                          controller: _searchController,
                          onChanged: _onSearchChanged,
                          decoration: InputDecoration(
                            hintText: 'Search snippets, lessons, or bookmarks...',
                            prefixIcon: const Icon(Icons.search),
                            isDense: true,
                            suffixIcon: _controller.searchQuery.isNotEmpty
                                ? IconButton(
                                    tooltip: 'Clear search',
                                    onPressed: () {
                                      _searchController.clear();
                                      _controller.setSearchQuery('');
                                    },
                                    icon: const Icon(Icons.close),
                                  )
                                : null,
                          ),
                        ),
                      ),
                      Expanded(
                        child: IndexedStack(
                          index: _selectedIndex,
                          children: destinations,
                        ),
                      ),
                    ],
                  ),
                ),
                floatingActionButton: (_selectedIndex == 0 || _selectedIndex == 3)
                    ? FloatingActionButton.extended(
                        onPressed: () => _openEditor(scaffoldContext),
                        icon: const Icon(Icons.add),
                        label: const Text('Snippet'),
                      )
                    : null,
                bottomNavigationBar: NavigationBar(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (index) =>
                      setState(() => _selectedIndex = index),
                  destinations: const [
                    NavigationDestination(
                      icon: Icon(Icons.dashboard_outlined),
                      selectedIcon: Icon(Icons.dashboard),
                      label: 'Dashboard',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.school_outlined),
                      selectedIcon: Icon(Icons.school),
                      label: 'Learn',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.quiz_outlined),
                      selectedIcon: Icon(Icons.quiz),
                      label: 'Quiz',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.menu_book_outlined),
                      selectedIcon: Icon(Icons.menu_book),
                      label: 'Reference',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.bookmark_outline),
                      selectedIcon: Icon(Icons.bookmark),
                      label: 'Bookmarks',
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
