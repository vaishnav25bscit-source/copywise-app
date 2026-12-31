import 'package:material_ui/material_ui.dart';

import '../models/snippet.dart';
import '../models/snippet_category.dart';
import '../utils/formatters.dart';
import '../utils/validators.dart';

class SnippetEditorScreen extends StatefulWidget {
  const SnippetEditorScreen({
    super.key,
    this.existing,
    this.initialContent,
  });

  final Snippet? existing;
  final String? initialContent;

  @override
  State<SnippetEditorScreen> createState() => _SnippetEditorScreenState();
}

class SnippetEditorResult {
  const SnippetEditorResult({
    required this.title,
    required this.content,
    required this.category,
    required this.isPinned,
  });

  final String title;
  final String content;
  final SnippetCategory category;
  final bool isPinned;
}

class _SnippetEditorScreenState extends State<SnippetEditorScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _contentController;
  late SnippetCategory _category;
  late bool _isPinned;

  bool get _isEditing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.existing?.title ?? '');
    _contentController = TextEditingController(
      text: widget.existing?.content ?? widget.initialContent ?? '',
    );
    _category = widget.existing?.category ?? SnippetCategory.general;
    _isPinned = widget.existing?.isPinned ?? false;
    _contentController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    Navigator.of(context).pop(
      SnippetEditorResult(
        title: _titleController.text.trim(),
        content: _contentController.text.trim(),
        category: _category,
        isPinned: _isPinned,
      ),
    );
  }

  void _insertPlaceholder() {
    final selection = _contentController.selection;
    const token = '{{name}}';
    final text = _contentController.text;
    final start = selection.isValid ? selection.start : text.length;
    final end = selection.isValid ? selection.end : text.length;
    final updated = text.replaceRange(start, end, token);
    _contentController.value = TextEditingValue(
      text: updated,
      selection: TextSelection.collapsed(offset: start + token.length),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = _contentController.text;
    final words = CopyWiseFormatters.wordCount(text);
    final chars = text.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit snippet' : 'New snippet'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FilledButton(
              onPressed: _save,
              child: const Text('Save'),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
            children: [
              TextFormField(
                controller: _titleController,
                validator: CopyWiseValidators.title,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  hintText: 'e.g., Follow-Up Email',
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Category',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final category in SnippetCategory.values)
                    ChoiceChip(
                      avatar: Icon(
                        category.icon,
                        size: 16,
                        color: _category == category ? null : category.accent,
                      ),
                      label: Text(category.label),
                      selected: _category == category,
                      onSelected: (_) => setState(() => _category = category),
                    ),
                ],
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Text(
                    'Content',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: _insertPlaceholder,
                    icon: const Icon(Icons.data_object, size: 16),
                    label: const Text('Insert {{var}}'),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              TextFormField(
                controller: _contentController,
                validator: CopyWiseValidators.content,
                minLines: 7,
                maxLines: 14,
                decoration: const InputDecoration(
                  hintText:
                      'Write or paste reusable text. Use {{name}} for fill-in variables.',
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '$words words • $chars characters',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
              const SizedBox(height: 16),
              Card(
                margin: EdgeInsets.zero,
                child: SwitchListTile(
                  value: _isPinned,
                  onChanged: (value) => setState(() => _isPinned = value),
                  title: const Text('Pin to Home'),
                  subtitle: const Text('Keep this snippet within one tap on Home'),
                  secondary: const Icon(Icons.push_pin_outlined),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
