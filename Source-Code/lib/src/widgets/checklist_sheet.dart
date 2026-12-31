import 'package:material_ui/material_ui.dart';

import '../providers/copywise_controller.dart';

class ChecklistItem {
  const ChecklistItem({
    required this.id,
    required this.group,
    required this.label,
  });

  final String id;
  final String group;
  final String label;
}

const List<ChecklistItem> kPreSubmissionChecklist = [
  ChecklistItem(
    id: 'attr-creator',
    group: 'Attributes',
    label: 'Creator name, work title, and publication year are credited.',
  ),
  ChecklistItem(
    id: 'attr-changes',
    group: 'Attributes',
    label: 'Any edits, crops, or modifications to reused work are clearly noted.',
  ),
  ChecklistItem(
    id: 'lic-type',
    group: 'Licenses',
    label: 'License type is verified (Public Domain, CC0, CC BY, MIT, or Fair Use).',
  ),
  ChecklistItem(
    id: 'lic-terms',
    group: 'Licenses',
    label: 'Non-commercial, ShareAlike, and NoDerivatives rules are respected.',
  ),
  ChecklistItem(
    id: 'src-urls',
    group: 'Source Links',
    label: 'Direct working source URLs are saved for every image, slide, and code snippet.',
  ),
  ChecklistItem(
    id: 'src-date',
    group: 'Source Links',
    label: 'Access date is recorded for web resources and online documentation.',
  ),
  ChecklistItem(
    id: 'perm-written',
    group: 'Permissions',
    label: 'Written permission is obtained for any copyrighted or unlicensed material.',
  ),
  ChecklistItem(
    id: 'perm-ai',
    group: 'Permissions',
    label: 'AI-assisted drafts are reviewed, rewritten, and disclosed per college policy.',
  ),
];

Future<void> showChecklistSheet(
  BuildContext context, {
  CopyWiseController? controller,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _ChecklistSheet(controller: controller),
  );
}

class _ChecklistSheet extends StatefulWidget {
  const _ChecklistSheet({this.controller});

  final CopyWiseController? controller;

  @override
  State<_ChecklistSheet> createState() => _ChecklistSheetState();
}

class _ChecklistSheetState extends State<_ChecklistSheet> {
  final Set<String> _localChecked = {};

  Set<String> get _checked =>
      widget.controller?.checkedChecklistIds ?? _localChecked;

  void _toggle(String id) {
    final ctrl = widget.controller;
    if (ctrl != null) {
      ctrl.toggleChecklistItem(id);
    } else {
      setState(() {
        if (!_localChecked.add(id)) _localChecked.remove(id);
      });
    }
  }

  void _reset() {
    final ctrl = widget.controller;
    if (ctrl != null) {
      ctrl.resetChecklist();
    } else {
      setState(_localChecked.clear);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final ctrl = widget.controller;

    Widget buildBody() {
      final total = kPreSubmissionChecklist.length;
      final done = _checked.where((id) => kPreSubmissionChecklist.any((i) => i.id == id)).length;
      final progress = total == 0 ? 0.0 : done / total;
      final isReady = done == total;

      return SingleChildScrollView(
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
                    'Pre-submission checklist',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                Text(
                  '$done/$total',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: isReady ? const Color(0xFF10B981) : colors.primary,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: colors.surfaceContainerHighest,
                color: isReady ? const Color(0xFF10B981) : colors.primary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              isReady
                  ? 'All checks complete — ready to submit!'
                  : 'Educational use only, not legal advice.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: isReady ? const Color(0xFF10B981) : colors.onSurfaceVariant,
                    fontWeight: isReady ? FontWeight.w700 : null,
                  ),
            ),
            const SizedBox(height: 12),
            for (final group in const ['Attributes', 'Licenses', 'Source Links', 'Permissions']) ...[
              Padding(
                padding: const EdgeInsets.only(top: 6, bottom: 2),
                child: Text(
                  group,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.w800,
                      ),
                ),
              ),
              for (final item in kPreSubmissionChecklist.where((i) => i.group == group))
                CheckboxListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  value: _checked.contains(item.id),
                  title: Text(item.label),
                  onChanged: (_) => _toggle(item.id),
                ),
            ],
            const SizedBox(height: 10),
            Row(
              children: [
                if (done > 0) ...[
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _reset,
                      icon: const Icon(Icons.refresh, size: 18),
                      label: const Text('Reset'),
                    ),
                  ),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: FilledButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Done'),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    }

    if (ctrl == null) return buildBody();
    return ListenableBuilder(
      listenable: ctrl,
      builder: (_, __) => buildBody(),
    );
  }
}
