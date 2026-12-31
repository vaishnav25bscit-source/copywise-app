import 'package:material_ui/material_ui.dart';

import '../providers/copywise_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.controller,
    required this.onExportJson,
    required this.onRestoreStarters,
    required this.onClearHistory,
  });

  final CopyWiseController controller;
  final VoidCallback onExportJson;
  final VoidCallback onRestoreStarters;
  final VoidCallback onClearHistory;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 100),
        children: [
          Text(
            'Settings',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 18),
          Text(
            'Appearance',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 8),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Theme mode',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 12),
                  SegmentedButton<ThemeMode>(
                    segments: const [
                      ButtonSegment(
                        value: ThemeMode.system,
                        icon: Icon(Icons.brightness_auto_outlined),
                        label: Text('Auto'),
                      ),
                      ButtonSegment(
                        value: ThemeMode.light,
                        icon: Icon(Icons.light_mode_outlined),
                        label: Text('Light'),
                      ),
                      ButtonSegment(
                        value: ThemeMode.dark,
                        icon: Icon(Icons.dark_mode_outlined),
                        label: Text('Dark'),
                      ),
                    ],
                    selected: {controller.themeMode},
                    onSelectionChanged: (selection) {
                      controller.setThemeMode(selection.first);
                    },
                  ),
                  const SizedBox(height: 20),
                  const Divider(height: 1),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Text(
                        'Text size',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      const Spacer(),
                      Text(
                        '${(controller.fontScale * 100).round()}%',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: colors.primary,
                            ),
                      ),
                    ],
                  ),
                  Slider(
                    value: controller.fontScale,
                    min: CopyWiseController.minFontScale,
                    max: CopyWiseController.maxFontScale,
                    divisions: 11,
                    label: '${(controller.fontScale * 100).round()}%',
                    onChanged: controller.setFontScale,
                  ),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final preset in const <(String, double)>[
                        ('Small', 0.9),
                        ('Default', 1.0),
                        ('Large', 1.15),
                        ('XL', 1.3),
                      ])
                        ChoiceChip(
                          label: Text(preset.$1),
                          selected: (controller.fontScale - preset.$2).abs() < 0.03,
                          onSelected: (_) => controller.setFontScale(preset.$2),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colors.surfaceContainerHighest.withAlpha(110),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Preview: Clear, readable text at ${(controller.fontScale * 100).round()}% scale.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Data & backup',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 8),
          Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.download_outlined),
                  title: const Text('Export snippets as JSON'),
                  subtitle: const Text('Copy a full local backup to clipboard'),
                  onTap: onExportJson,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.restore_outlined),
                  title: const Text('Restore starter snippets'),
                  subtitle: const Text('Adds any missing built-in templates'),
                  onTap: onRestoreStarters,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.delete_sweep_outlined, color: colors.error),
                  title: Text(
                    'Clear copy history',
                    style: TextStyle(color: colors.error),
                  ),
                  subtitle: Text('${controller.history.length} saved entries'),
                  onTap: onClearHistory,
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'About',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 8),
          const Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.verified_user_outlined),
                  title: Text('CopyWise v1.0.0'),
                  subtitle: Text(
                    '100% offline-first. Your snippets and copy history stay on this device.',
                  ),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.info_outline),
                  title: Text('Disclaimer'),
                  subtitle: Text('Educational use only, not legal advice.'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
