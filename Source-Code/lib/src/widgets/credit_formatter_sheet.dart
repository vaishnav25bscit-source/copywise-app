import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

enum CreditType {
  article('Article', Icons.article_outlined),
  image('Image', Icons.image_outlined),
  dataset('Dataset', Icons.table_chart_outlined),
  code('Code snippet', Icons.code_rounded);

  const CreditType(this.label, this.icon);

  final String label;
  final IconData icon;
}

/// Formats a clean offline attribution/credit line for common student assets.
String formatCreditLine({
  required CreditType type,
  required String title,
  required String author,
  required String year,
  required String license,
  required String url,
}) {
  final cleanTitle = title.trim().isEmpty ? 'Untitled' : title.trim();
  final cleanAuthor = author.trim().isEmpty ? 'Unknown author' : author.trim();
  final cleanYear = year.trim();
  final cleanLicense = license.trim();
  final cleanUrl = url.trim();

  final parts = <String>[];
  switch (type) {
    case CreditType.article:
      parts.add('$cleanAuthor${cleanYear.isNotEmpty ? ' ($cleanYear)' : ''}. "$cleanTitle."');
    case CreditType.image:
      parts.add('Image: "$cleanTitle" by $cleanAuthor${cleanYear.isNotEmpty ? ' ($cleanYear)' : ''}.');
    case CreditType.dataset:
      parts.add('Dataset: $cleanTitle — $cleanAuthor${cleanYear.isNotEmpty ? ' ($cleanYear)' : ''}.');
    case CreditType.code:
      parts.add('Code: $cleanTitle by $cleanAuthor${cleanYear.isNotEmpty ? ' ($cleanYear)' : ''}.');
  }
  if (cleanLicense.isNotEmpty) parts.add('License: $cleanLicense.');
  if (cleanUrl.isNotEmpty) parts.add('Source: $cleanUrl');
  return parts.join(' ');
}

Future<void> showCreditFormatterSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => const _CreditFormatterSheet(),
  );
}

class _CreditFormatterSheet extends StatefulWidget {
  const _CreditFormatterSheet();

  @override
  State<_CreditFormatterSheet> createState() => _CreditFormatterSheetState();
}

class _CreditFormatterSheetState extends State<_CreditFormatterSheet> {
  CreditType _type = CreditType.article;
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _yearController = TextEditingController(text: '2026');
  final _licenseController = TextEditingController(text: 'CC BY 4.0');
  final _urlController = TextEditingController();

  @override
  void initState() {
    super.initState();
    for (final c in [
      _titleController,
      _authorController,
      _yearController,
      _licenseController,
      _urlController,
    ]) {
      c.addListener(() => setState(() {}));
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    _yearController.dispose();
    _licenseController.dispose();
    _urlController.dispose();
    super.dispose();
  }

  String get _preview => formatCreditLine(
        type: _type,
        title: _titleController.text,
        author: _authorController.text,
        year: _yearController.text,
        license: _licenseController.text,
        url: _urlController.text,
      );

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final viewInsets = MediaQuery.of(context).viewInsets;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 20 + viewInsets.bottom),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(Icons.auto_fix_high_outlined, color: colors.primary),
                const SizedBox(width: 10),
                Text(
                  'Credit line formatter',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              '100% offline attribution builder for articles, images, datasets, and code.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final t in CreditType.values)
                  ChoiceChip(
                    avatar: Icon(t.icon, size: 16),
                    label: Text(t.label),
                    selected: _type == t,
                    onSelected: (_) => setState(() => _type = t),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Title / asset name',
                hintText: 'e.g., Sorting Algorithms Guide',
                isDense: true,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: TextField(
                    controller: _authorController,
                    decoration: const InputDecoration(
                      labelText: 'Author / creator',
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _yearController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Year',
                      isDense: true,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _licenseController,
              decoration: const InputDecoration(
                labelText: 'License',
                hintText: 'e.g., CC BY 4.0, CC0, MIT',
                isDense: true,
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _urlController,
              keyboardType: TextInputType.url,
              decoration: const InputDecoration(
                labelText: 'Source URL',
                hintText: 'https://example.com',
                isDense: true,
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colors.surfaceContainerHighest.withAlpha(110),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Formatted credit line',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 4),
                  SelectableText(
                    _preview,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Close'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: _preview));
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          const SnackBar(
                            content: Text('Copied formatted credit line'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                    },
                    icon: const Icon(Icons.copy_rounded, size: 16),
                    label: const Text('Copy credit'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
