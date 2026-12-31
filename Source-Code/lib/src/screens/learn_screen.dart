import 'package:material_ui/material_ui.dart';

import '../providers/copywise_controller.dart';
import '../widgets/empty_state.dart';
import '../widgets/glossary_text.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({
    super.key,
    required this.controller,
  });

  final CopyWiseController controller;

  @override
  Widget build(BuildContext context) {
    final lessons = controller.filteredLessons;
    final topics = controller.lessonTopics;
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 6),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              for (final topic in topics) ...[
                FilterChip(
                  label: Text(topic),
                  selected: controller.selectedLessonTopic == topic,
                  onSelected: (_) => controller.setSelectedLessonTopic(topic),
                ),
                const SizedBox(width: 8),
              ],
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
          child: Text(
            '${lessons.length} ${lessons.length == 1 ? 'lesson' : 'lessons'}',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
          ),
        ),
        Expanded(
          child: lessons.isEmpty
              ? const EmptyState(
                  icon: Icons.school_outlined,
                  title: 'No matching lessons',
                  subtitle: 'Try another topic filter or clear the top search bar.',
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 100),
                  itemCount: lessons.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final lesson = lessons[index];
                    final bookmarked = controller.isLessonBookmarked(lesson.id);
                    final completed = controller.isLessonCompleted(lesson.id);

                    return Card(
                      margin: EdgeInsets.zero,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: () => controller.markLessonRead(lesson.id),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: colors.primaryContainer.withAlpha(120),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(lesson.icon, size: 18, color: colors.primary),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          lesson.title,
                                          style: Theme.of(context).textTheme.titleMedium,
                                        ),
                                        Text(
                                          '${lesson.category} • ${lesson.readTime} read',
                                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                color: colors.onSurfaceVariant,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: bookmarked ? 'Remove bookmark' : 'Bookmark lesson',
                                    onPressed: () => controller.toggleLessonBookmark(lesson.id),
                                    icon: Icon(
                                      bookmarked ? Icons.bookmark : Icons.bookmark_outline,
                                      color: bookmarked ? colors.primary : colors.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text(
                                lesson.summary,
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                              const SizedBox(height: 6),
                              GlossaryText(
                                text: lesson.body,
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: colors.onSurfaceVariant,
                                    ),
                              ),
                              const SizedBox(height: 12),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: FilterChip(
                                  selected: completed,
                                  onSelected: (_) => controller.toggleLessonCompleted(lesson.id),
                                  avatar: Icon(
                                    completed
                                        ? Icons.check_circle_rounded
                                        : Icons.radio_button_unchecked,
                                    size: 18,
                                    color: completed ? colors.primary : colors.onSurfaceVariant,
                                  ),
                                  label: Text(completed ? 'Completed' : 'Mark complete'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
