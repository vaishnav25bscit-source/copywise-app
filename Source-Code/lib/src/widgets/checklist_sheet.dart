import 'package:material_ui/material_ui.dart';

Future<void> showChecklistSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => const _ChecklistSheet(),
  );
}

class _ChecklistSheet extends StatefulWidget {
  const _ChecklistSheet();

  @override
  State<_ChecklistSheet> createState() => _ChecklistSheetState();
}

class _ChecklistSheetState extends State<_ChecklistSheet> {
  static const List<String> _items = [
    'Confirm you have permission or a valid license to reuse the material.',
    'Check whether the work is public domain, Creative Commons, or fair use.',
    'Credit the original author, title, source, and publication year.',
    'Avoid copying full works when a brief quote or summary works.',
    'Keep a local note of the source URL and access date.',
  ];

  final Set<int> _checked = {};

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
              Icon(Icons.checklist_rounded, color: colors.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Copyright & citation checklist',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              Text(
                '${_checked.length}/${_items.length}',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: colors.primary,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Educational use only, not legal advice.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 12),
          for (var i = 0; i < _items.length; i++)
            CheckboxListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              value: _checked.contains(i),
              title: Text(_items[i]),
              onChanged: (value) {
                setState(() {
                  if (value == true) {
                    _checked.add(i);
                  } else {
                    _checked.remove(i);
                  }
                });
              },
            ),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }
}
