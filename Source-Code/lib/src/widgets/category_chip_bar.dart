import 'package:material_ui/material_ui.dart';

import '../models/snippet_category.dart';

class CategoryChipBar extends StatelessWidget {
  const CategoryChipBar({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final SnippetCategory? selected;
  final ValueChanged<SnippetCategory?> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          FilterChip(
            label: const Text('All'),
            selected: selected == null,
            onSelected: (_) => onSelected(null),
          ),
          const SizedBox(width: 8),
          for (final category in SnippetCategory.values) ...[
            FilterChip(
              avatar: Icon(
                category.icon,
                size: 16,
                color: selected == category ? null : category.accent,
              ),
              label: Text(category.label),
              selected: selected == category,
              onSelected: (_) => onSelected(selected == category ? null : category),
            ),
            const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }
}
