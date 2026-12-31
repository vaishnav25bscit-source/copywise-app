import 'package:material_ui/material_ui.dart';

import '../providers/copywise_controller.dart';
import 'auth_screen.dart';

class SettingsScreen extends StatefulWidget {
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
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  Future<void> _editProfile() async {
    final profile = widget.controller.userProfile;
    final nameController = TextEditingController(text: profile.displayName);
    final roleController = TextEditingController(text: profile.role);
    final goalController = TextEditingController(text: profile.goal);

    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Edit local profile'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Display name'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: roleController,
                decoration: const InputDecoration(labelText: 'Role'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: goalController,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Learning goal'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (saved == true) {
      await widget.controller.updateUserProfile(
        displayName: nameController.text,
        role: roleController.text,
        goal: goalController.text,
      );
    }
    nameController.dispose();
    roleController.dispose();
    goalController.dispose();
  }

  Future<void> _importJsonBackup() async {
    final jsonController = TextEditingController();
    String? error;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          title: const Text('Import JSON backup'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: jsonController,
                minLines: 5,
                maxLines: 9,
                decoration: InputDecoration(
                  hintText: 'Paste exported CopyWise JSON here...',
                  errorText: error,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                final err = await widget.controller
                    .importBackupFromJson(jsonController.text);
                if (!dialogContext.mounted) return;
                if (err != null) {
                  setDialogState(() => error = err);
                  return;
                }
                Navigator.of(dialogContext).pop();
                if (mounted) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      const SnackBar(
                        content: Text('Imported local JSON backup'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                }
              },
              child: const Text('Import'),
            ),
          ],
        ),
      ),
    );
    jsonController.dispose();
  }

  Future<void> _confirmResetProgress() async {
    final name = widget.controller.studentDisplayName;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Reset progress?'),
        content: Text(
          'Clear completed lessons, quiz scores, streak, checklist checks, and bookmarks for "$name"? Your saved snippets and accounts will stay.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(dialogContext).colorScheme.error,
              foregroundColor: Theme.of(dialogContext).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Reset progress'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await widget.controller.resetCurrentProfileProgress();
    if (mounted) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text('Progress reset for "$name"'),
            behavior: SnackBarBehavior.floating,
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final controller = widget.controller;
    final profile = controller.userProfile;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 100),
        children: [
          Text(
            'Profile',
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
                  leading: CircleAvatar(
                    backgroundColor: colors.primaryContainer,
                    child: Icon(Icons.person_outline, color: colors.primary),
                  ),
                  title: Text(
                    profile.displayName,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text('${profile.role}\n${profile.goal}'),
                  isThreeLine: true,
                  trailing: IconButton(
                    tooltip: 'Edit profile',
                    onPressed: _editProfile,
                    icon: const Icon(Icons.edit_outlined),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(
                    controller.activeAccount != null
                        ? Icons.verified_outlined
                        : controller.isGuestMode
                            ? Icons.explore_outlined
                            : Icons.login_rounded,
                  ),
                  title: Text(
                    controller.activeAccount != null
                        ? 'Signed in as ${controller.activeAccount!.email}'
                        : controller.isGuestMode
                            ? 'Browsing as Guest'
                            : 'Offline login & sign-up',
                  ),
                  subtitle: Text(
                    controller.activeAccount != null
                        ? 'Local session stored on device'
                        : controller.isGuestMode
                            ? 'Exploring without an account — local progress is still saved'
                            : 'Create a local account or continue as guest',
                  ),
                  trailing: controller.activeAccount != null
                      ? TextButton.icon(
                          onPressed: controller.signOut,
                          icon: const Icon(Icons.logout_rounded, size: 18),
                          label: const Text('Sign out'),
                        )
                      : FilledButton.tonal(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => AuthScreen(controller: controller),
                              ),
                            );
                          },
                          child: Text(controller.isGuestMode ? 'Sign in' : 'Log in'),
                        ),
                ),
                if (controller.savedAccounts.isNotEmpty) ...[
                  const Divider(height: 1),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Switch profile',
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              color: colors.onSurfaceVariant,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ),
                  ),
                  for (final account in controller.savedAccounts)
                    ListTile(
                      dense: true,
                      leading: Icon(
                        controller.activeAccount?.email == account.email
                            ? Icons.check_circle_rounded
                            : Icons.account_circle_outlined,
                        color: controller.activeAccount?.email == account.email
                            ? colors.primary
                            : colors.onSurfaceVariant,
                      ),
                      title: Text(account.displayName),
                      subtitle: Text(account.email),
                      onTap: () => controller.switchAccount(account.email),
                    ),
                ],
                const Divider(height: 1),
                ListTile(
                  dense: true,
                  leading: const Icon(Icons.person_add_alt_1_outlined),
                  title: const Text('Add another local account'),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => AuthScreen(
                          controller: controller,
                          initialSignUp: true,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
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
            'Local JSON data (no API needed)',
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
                  leading: const Icon(Icons.storage_outlined),
                  title: const Text('Offline JSON snapshot'),
                  subtitle: Text(
                    '1 profile • ${controller.lessons.length} lessons • '
                    '${controller.allSnippets.length} examples • '
                    '${controller.quizQuestions.length} quiz questions',
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.download_outlined),
                  title: const Text('Export full JSON backup'),
                  subtitle: const Text(
                    'Copies profile, lessons, examples, quiz stats & history',
                  ),
                  onTap: widget.onExportJson,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.upload_outlined),
                  title: const Text('Import JSON backup'),
                  subtitle: const Text('Restore saved data by pasting local JSON'),
                  onTap: _importJsonBackup,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.restart_alt_rounded, color: colors.error),
                  title: Text(
                    'Reset profile progress',
                    style: TextStyle(color: colors.error),
                  ),
                  subtitle: Text(
                    'Resets lessons, quiz scores, streak & bookmarks for ${controller.studentDisplayName}',
                  ),
                  onTap: _confirmResetProgress,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.restore_outlined),
                  title: const Text('Restore starter examples'),
                  subtitle: const Text('Adds any missing examples from assets/data/'),
                  onTap: widget.onRestoreStarters,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.delete_sweep_outlined, color: colors.error),
                  title: Text(
                    'Clear copy history',
                    style: TextStyle(color: colors.error),
                  ),
                  subtitle: Text('${controller.history.length} saved entries'),
                  onTap: widget.onClearHistory,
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
                    '100% offline-first. Zero APIs required — all data stays in local JSON on this device.',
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
