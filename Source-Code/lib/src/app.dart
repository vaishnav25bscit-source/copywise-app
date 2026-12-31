import 'package:material_ui/material_ui.dart';

import 'models/copy_history_entry.dart';
import 'models/snippet.dart';
import 'providers/copywise_controller.dart';
import 'screens/history_screen.dart';
import 'screens/home_screen.dart';
import 'screens/library_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/snippet_editor_screen.dart';
import 'theme/app_theme.dart';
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
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? CopyWiseController();
    if (!_controller.isLoaded) {
      _controller.load();
    }
  }

  @override
  void dispose() {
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
              final destinations = <Widget>[
                HomeScreen(
                  controller: _controller,
                  onCreateSnippet: () => _openEditor(scaffoldContext),
                  onPasteFromClipboard: () => _pasteFromClipboard(scaffoldContext),
                  onCopySnippet: (snippet) => _copySnippet(scaffoldContext, snippet),
                  onEditSnippet: (snippet) => _openEditor(scaffoldContext, existing: snippet),
                  onOpenLibrary: () => setState(() => _selectedIndex = 1),
                ),
                LibraryScreen(
                  controller: _controller,
                  onCreateSnippet: () => _openEditor(scaffoldContext),
                  onCopySnippet: (snippet) => _copySnippet(scaffoldContext, snippet),
                  onEditSnippet: (snippet) => _openEditor(scaffoldContext, existing: snippet),
                  onDeleteSnippet: (snippet) => _deleteSnippet(scaffoldContext, snippet),
                ),
                HistoryScreen(
                  controller: _controller,
                  onRecopy: (entry) => _recopyEntry(scaffoldContext, entry),
                  onClearHistory: () async {
                    await _controller.clearHistory();
                    if (scaffoldContext.mounted) {
                      _showSnack(scaffoldContext, 'Cleared copy history');
                    }
                  },
                ),
                SettingsScreen(
                  controller: _controller,
                  onExportJson: () => _exportJson(scaffoldContext),
                  onRestoreStarters: () async {
                    await _controller.restoreStarterSnippets();
                    if (scaffoldContext.mounted) {
                      _showSnack(scaffoldContext, 'Restored starter snippets');
                    }
                  },
                  onClearHistory: () async {
                    await _controller.clearHistory();
                    if (scaffoldContext.mounted) {
                      _showSnack(scaffoldContext, 'Cleared copy history');
                    }
                  },
                ),
              ];

              return Scaffold(
                body: IndexedStack(index: _selectedIndex, children: destinations),
                floatingActionButton: _selectedIndex < 2
                    ? FloatingActionButton.extended(
                        onPressed: () => _openEditor(scaffoldContext),
                        icon: const Icon(Icons.add),
                        label: const Text('Snippet'),
                      )
                    : null,
                bottomNavigationBar: NavigationBar(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (index) => setState(() => _selectedIndex = index),
                  destinations: const [
                    NavigationDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(Icons.home),
                      label: 'Home',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.collections_bookmark_outlined),
                      selectedIcon: Icon(Icons.collections_bookmark),
                      label: 'Library',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.history_outlined),
                      selectedIcon: Icon(Icons.history),
                      label: 'History',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.settings_outlined),
                      selectedIcon: Icon(Icons.settings),
                      label: 'Settings',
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
