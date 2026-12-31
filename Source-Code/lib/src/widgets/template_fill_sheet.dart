import 'package:material_ui/material_ui.dart';

import '../models/snippet.dart';

Future<String?> showTemplateFillSheet(BuildContext context, Snippet snippet) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) => _TemplateFillSheet(snippet: snippet),
  );
}

class _TemplateFillSheet extends StatefulWidget {
  const _TemplateFillSheet({required this.snippet});

  final Snippet snippet;

  @override
  State<_TemplateFillSheet> createState() => _TemplateFillSheetState();
}

class _TemplateFillSheetState extends State<_TemplateFillSheet> {
  late final Map<String, TextEditingController> _controllers;

  @override
  void initState() {
    super.initState();
    _controllers = {
      for (final key in widget.snippet.placeholders)
        key: TextEditingController(),
    };
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _submit() {
    final values = {
      for (final entry in _controllers.entries)
        entry.key: entry.value.text.trim(),
    };
    Navigator.of(context).pop(widget.snippet.resolveWith(values));
  }

  @override
  Widget build(BuildContext context) {
    final viewInsets = MediaQuery.of(context).viewInsets;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 20 + viewInsets.bottom),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Fill template',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.snippet.title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 16),
            for (final key in widget.snippet.placeholders) ...[
              TextField(
                controller: _controllers[key],
                decoration: InputDecoration(
                  labelText: key,
                  hintText: 'Enter $key',
                ),
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 12),
            ],
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () =>
                        Navigator.of(context).pop(widget.snippet.content),
                    child: const Text('Copy raw'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _submit,
                    icon: const Icon(Icons.copy_rounded),
                    label: const Text('Copy filled'),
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
