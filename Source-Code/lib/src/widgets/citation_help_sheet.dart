import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'credit_formatter_sheet.dart';

Future<void> showCitationHelpSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => const _CitationHelpSheet(),
  );
}

class _CitationHelpSheet extends StatelessWidget {
  const _CitationHelpSheet();

  static const List<(String, String)> _templates = [
    (
      'APA 7th',
      'Author, A. A. (Year). Title of work. Site Name. https://example.com',
    ),
    (
      'MLA 9th',
      'Author Last, First. "Title of Source." Container, Date, https://example.com.',
    ),
    (
      'IEEE',
      'A. Author, "Title of paper," Journal/Site, vol. X, no. Y, Year.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(Icons.format_quote_rounded, color: colors.primary),
              const SizedBox(width: 10),
              Text(
                'Citation help',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Tap Copy on any format template to paste into your notes.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 14),
          for (final entry in _templates) ...[
            Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          entry.$1,
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                        ),
                        const Spacer(),
                        TextButton.icon(
                          onPressed: () {
                            Clipboard.setData(ClipboardData(text: entry.$2));
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                SnackBar(
                                  content: Text('Copied ${entry.$1} template'),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                          },
                          icon: const Icon(Icons.copy_rounded, size: 16),
                          label: const Text('Copy'),
                        ),
                      ],
                    ),
                    Text(
                      entry.$2,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
          FilledButton.tonalIcon(
            onPressed: () {
              Navigator.of(context).pop();
              showCreditFormatterSheet(context);
            },
            icon: const Icon(Icons.auto_fix_high_outlined, size: 18),
            label: const Text('Open credit line formatter'),
          ),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
