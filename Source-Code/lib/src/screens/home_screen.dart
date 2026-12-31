import 'package:material_ui/material_ui.dart';

import '../models/snippet.dart';
import '../providers/copywise_controller.dart';
import '../widgets/empty_state.dart';
import '../widgets/snippet_card.dart';
import '../widgets/stat_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.controller,
    required this.onCreateSnippet,
    required this.onPasteFromClipboard,
    required this.onCopySnippet,
    required this.onEditSnippet,
    required this.onOpenLibrary,
    required this.onResumeLastLesson,
    required this.onStartQuickQuiz,
    required this.onOpenChecklist,
    required this.onOpenCitationHelp,
  });

  final CopyWiseController controller;
  final VoidCallback onCreateSnippet;
  final VoidCallback onPasteFromClipboard;
  final ValueChanged<Snippet> onCopySnippet;
  final ValueChanged<Snippet> onEditSnippet;
  final VoidCallback onOpenLibrary;
  final VoidCallback onResumeLastLesson;
  final VoidCallback onStartQuickQuiz;
  final VoidCallback onOpenChecklist;
  final VoidCallback onOpenCitationHelp;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final pinned = controller.pinnedSnippets;
    final recent = controller.recentSnippets.take(3).toList();
    final progress = controller.courseProgress;
    final progressPercent = (progress * 100).round();
    final completedLessons = controller.completedLessonsCount;
    final totalLessons = controller.lessons.length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
      children: [
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: colors.primaryContainer,
                      foregroundColor: colors.onPrimaryContainer,
                      child: Text(
                        controller.studentInitials,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Welcome back,',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                          ),
                          Text(
                            controller.studentDisplayName,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '$progressPercent%',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  'Copyright course progress',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: colors.surfaceContainerHighest,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '$completedLessons of $totalLessons lessons completed'
                  ' • Quiz: ${controller.quizAttempts > 0 ? "Done" : "Not started"}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [colors.primary, colors.tertiary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'READY TO COPY',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Save once. Reuse in one tap.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    FilledButton.icon(
                      onPressed: onCreateSnippet,
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: colors.primary,
                      ),
                      icon: const Icon(Icons.add),
                      label: const Text('New snippet'),
                    ),
                    OutlinedButton.icon(
                      onPressed: onPasteFromClipboard,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white70),
                      ),
                      icon: const Icon(Icons.content_paste_go),
                      label: const Text('Paste clipboard'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: StatTile(
                  label: 'Chapters completed',
                  value: '$completedLessons/$totalLessons',
                  icon: Icons.menu_book_outlined,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatTile(
                  label: 'Avg quiz score',
                  value: controller.quizAttempts > 0
                      ? '${controller.averageQuizScorePercent}%'
                      : '—',
                  icon: Icons.quiz_outlined,
                  accent: const Color(0xFF10B981),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: StatTile(
                  label: 'Daily study streak',
                  value: '${controller.studyStreakDays}d',
                  icon: Icons.local_fire_department_outlined,
                  accent: const Color(0xFFF59E0B),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatTile(
                  label: 'Saved bookmarks',
                  value: '${controller.savedBookmarksCount}',
                  icon: Icons.bookmark_outline,
                  accent: const Color(0xFF8B5CF6),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            'Quick actions',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: FilledButton.tonalIcon(
                  onPressed: onResumeLastLesson,
                  icon: const Icon(Icons.play_arrow_rounded, size: 18),
                  label: const Text('Resume lesson'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.tonalIcon(
                  onPressed: onStartQuickQuiz,
                  icon: const Icon(Icons.quiz_outlined, size: 18),
                  label: const Text('Quick 5-Q quiz'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onOpenChecklist,
                  icon: const Icon(Icons.checklist_rounded, size: 18),
                  label: const Text('Checklist'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onOpenCitationHelp,
                  icon: const Icon(Icons.format_quote_rounded, size: 18),
                  label: const Text('Citation help'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Card(
            margin: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
                  child: Text(
                    'Study insights',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                ),
                ListTile(
                  dense: true,
                  leading: Icon(Icons.auto_stories_outlined, color: colors.primary),
                  title: const Text('Last read chapter'),
                  subtitle: Text(
                    controller.lastReadLesson != null
                        ? '${controller.lastReadLesson!.title} (${controller.lastReadLesson!.category})'
                        : 'Open a lesson in Learn to track your spot',
                  ),
                  onTap: onResumeLastLesson,
                ),
                const Divider(height: 1),
                ListTile(
                  dense: true,
                  leading: Icon(
                    Icons.lightbulb_outline,
                    color: controller.topMissedQuizQuestion != null
                        ? colors.error
                        : const Color(0xFF10B981),
                  ),
                  title: const Text('Top missed quiz concept'),
                  subtitle: Text(
                    controller.topMissedQuizQuestion != null
                        ? '${controller.topMissedQuizQuestion!.question} (${controller.topMissedCount} missed)'
                        : 'No missed concepts yet — take the quick quiz!',
                  ),
                  onTap: onStartQuickQuiz,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Text(
                'Pinned snippets',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const Spacer(),
              TextButton(
                onPressed: onOpenLibrary,
                child: const Text('See all'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (pinned.isEmpty)
            EmptyState(
              icon: Icons.push_pin_outlined,
              title: 'No pinned snippets yet',
              subtitle: 'Pin your favorite snippets to access them right from Home.',
              actionLabel: 'Browse library',
              onAction: onOpenLibrary,
            )
          else
            for (final snippet in pinned.take(4)) ...[
              SnippetCard(
                snippet: snippet,
                onCopy: () => onCopySnippet(snippet),
                onTogglePin: () => controller.togglePin(snippet.id),
                onEdit: () => onEditSnippet(snippet),
              ),
              const SizedBox(height: 12),
            ],
          if (pinned.isEmpty && recent.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              'Recently updated',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 8),
            for (final snippet in recent) ...[
              SnippetCard(
                snippet: snippet,
                onCopy: () => onCopySnippet(snippet),
                onTogglePin: () => controller.togglePin(snippet.id),
                onEdit: () => onEditSnippet(snippet),
              ),
              const SizedBox(height: 12),
            ],
          ],
          const SizedBox(height: 12),
          Center(
            child: Text(
              'Educational use only, not legal advice.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
            ),
          ),
        ],
      );
  }
}
