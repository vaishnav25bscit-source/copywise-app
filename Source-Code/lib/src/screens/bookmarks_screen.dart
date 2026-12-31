import 'package:material_ui/material_ui.dart';

import '../models/snippet.dart';
import '../providers/copywise_controller.dart';
import '../services/learning_data.dart';
import '../widgets/empty_state.dart';
import '../widgets/snippet_card.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({
    super.key,
    required this.controller,
    required this.onCopySnippet,
    required this.onEditSnippet,
    required this.onOpenReference,
  });

  final CopyWiseController controller;
  final ValueChanged<Snippet> onCopySnippet;
  final ValueChanged<Snippet> onEditSnippet;
  final VoidCallback onOpenReference;

  @override
  Widget build(BuildContext context) {
    final query = controller.searchQuery.trim().toLowerCase();
    final pinnedSnippets = controller.pinnedSnippets.where((snippet) {
      if (query.isEmpty) return true;
      return snippet.title.toLowerCase().contains(query) ||
          snippet.content.toLowerCase().contains(query) ||
          snippet.category.label.toLowerCase().contains(query);
    }).toList();

    final savedLessons = kLearnLessons.where((lesson) {
      if (!controller.isLessonBookmarked(lesson.id)) return false;
      if (query.isEmpty) return true;
      return lesson.title.toLowerCase().contains(query) ||
          lesson.summary.toLowerCase().contains(query);
    }).toList();

    if (pinnedSnippets.isEmpty && savedLessons.isEmpty) {
      return EmptyState(
        icon: Icons.bookmark_outline,
        title: 'No bookmarks yet',
        subtitle:
            'Pin snippets in Reference or bookmark guides in Learn to keep them here.',
        actionLabel: 'Browse reference',
        onAction: onOpenReference,
      );
    }

    final colors = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
      children: [
        if (pinnedSnippets.isNotEmpty) ...[
          Text(
            'Pinned snippets (${pinnedSnippets.length})',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 10),
          for (final snippet in pinnedSnippets) ...[
            SnippetCard(
              snippet: snippet,
              onCopy: () => onCopySnippet(snippet),
              onTogglePin: () => controller.togglePin(snippet.id),
              onEdit: () => onEditSnippet(snippet),
            ),
            const SizedBox(height: 12),
          ],
        ],
        if (savedLessons.isNotEmpty) ...[
          const SizedBox(height: 6),
          Text(
            'Saved lessons (${savedLessons.length})',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 10),
          for (final lesson in savedLessons) ...[
            Card(
              margin: EdgeInsets.zero,
              child: ListTile(
                leading: Icon(lesson.icon, color: colors.primary),
                title: Text(
                  lesson.title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(lesson.summary),
                trailing: IconButton(
                  tooltip: 'Remove bookmark',
                  onPressed: () => controller.toggleLessonBookmark(lesson.id),
                  icon: Icon(Icons.bookmark, color: colors.primary),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ],
      ],
    );
  }
}
