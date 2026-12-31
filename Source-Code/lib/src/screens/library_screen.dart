import 'package:material_ui/material_ui.dart';

import '../models/snippet.dart';
import '../providers/copywise_controller.dart';
import '../widgets/category_chip_bar.dart';
import '../widgets/empty_state.dart';
import '../widgets/snippet_card.dart';

class LibraryScreen extends StatefulWidget {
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
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.controller.searchQuery);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.controller.filteredSnippets;

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Library',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _searchController,
                  onChanged: widget.controller.setSearchQuery,
                  decoration: InputDecoration(
                    hintText: 'Search titles, text, or categories...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: widget.controller.searchQuery.isNotEmpty
                        ? IconButton(
                            onPressed: () {
                              _searchController.clear();
                              widget.controller.setSearchQuery('');
                            },
                            icon: const Icon(Icons.close),
                          )
                        : null,
                  ),
                ),
              ],
            ),
          ),
          CategoryChipBar(
            selected: widget.controller.selectedCategory,
            onSelected: widget.controller.setSelectedCategory,
          ),
          const SizedBox(height: 12),
          Expanded(
            child: items.isEmpty
                ? EmptyState(
                    icon: Icons.search_off_rounded,
                    title: 'No matching snippets',
                    subtitle: 'Try a different keyword or add a new snippet.',
                    actionLabel: 'New snippet',
                    onAction: widget.onCreateSnippet,
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 100),
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final snippet = items[index];
                      return SnippetCard(
                        snippet: snippet,
                        onCopy: () => widget.onCopySnippet(snippet),
                        onTogglePin: () => widget.controller.togglePin(snippet.id),
                        onEdit: () => widget.onEditSnippet(snippet),
                        onDelete: () => widget.onDeleteSnippet(snippet),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
