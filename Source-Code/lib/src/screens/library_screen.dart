import 'package:material_ui/material_ui.dart';

import '../models/snippet.dart';
import '../providers/copywise_controller.dart';
import '../widgets/category_chip_bar.dart';
import '../widgets/empty_state.dart';
import '../widgets/snippet_card.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({
    super.key,
    required this.controller,
    required this.onCreateSnippet,
    required this.onCopySnippet,
    required this.onEditSnippet,
    required this.onDeleteSnippet,
  });

  final CopyWiseController controller;
  final VoidCallback onCreateSnippet;
  final ValueChanged<Snippet> onCopySnippet;
  final ValueChanged<Snippet> onEditSnippet;
  final ValueChanged<Snippet> onDeleteSnippet;

  @override
  Widget build(BuildContext context) {
    final items = controller.filteredSnippets;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 6),
        CategoryChipBar(
          selected: controller.selectedCategory,
          onSelected: controller.setSelectedCategory,
        ),
        const SizedBox(height: 12),
        Expanded(
          child: items.isEmpty
              ? EmptyState(
                  icon: Icons.search_off_rounded,
                  title: 'No matching snippets',
                  subtitle: 'Try a different search term or add a new snippet.',
                  actionLabel: 'New snippet',
                  onAction: onCreateSnippet,
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 100),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final snippet = items[index];
                    return SnippetCard(
                      snippet: snippet,
                      onCopy: () => onCopySnippet(snippet),
                      onTogglePin: () => controller.togglePin(snippet.id),
                      onEdit: () => onEditSnippet(snippet),
                      onDelete: () => onDeleteSnippet(snippet),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
