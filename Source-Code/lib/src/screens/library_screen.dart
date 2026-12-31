import 'package:material_ui/material_ui.dart';

import '../models/snippet.dart';
import '../providers/copywise_controller.dart';
import '../widgets/category_chip_bar.dart';
import '../widgets/comparison_tables_card.dart';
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

  static const List<String> _statusTags = [
    'All',
    'SAFE',
    'CHECK LICENSE',
    'NEEDS PERMISSION',
  ];

  @override
  Widget build(BuildContext context) {
    final items = controller.filteredSnippets;
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 6),
        CategoryChipBar(
          selected: controller.selectedCategory,
          onSelected: controller.setSelectedCategory,
        ),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              for (final tag in _statusTags) ...[
                ChoiceChip(
                  label: Text(tag),
                  selected: controller.selectedStatusTag == tag,
                  onSelected: (_) => controller.setSelectedStatusTag(tag),
                ),
                const SizedBox(width: 8),
              ],
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
          child: Text(
            '${items.length} ${items.length == 1 ? 'card' : 'cards'}',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
          ),
        ),
        Expanded(
          child: items.isEmpty
              ? EmptyState(
                  icon: Icons.search_off_rounded,
                  title: 'No matching cards',
                  subtitle: 'Try a different topic/status filter or add a new snippet.',
                  actionLabel: 'New snippet',
                  onAction: onCreateSnippet,
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(0, 4, 0, 100),
                  itemCount: items.length + 1,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return const ComparisonTablesCard();
                    }
                    final snippet = items[index - 1];
                    return Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                      child: SnippetCard(
                        snippet: snippet,
                        onCopy: () => onCopySnippet(snippet),
                        onTogglePin: () => controller.togglePin(snippet.id),
                        onEdit: () => onEditSnippet(snippet),
                        onDelete: () => onDeleteSnippet(snippet),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
