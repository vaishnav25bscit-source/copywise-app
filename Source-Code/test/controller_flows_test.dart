import 'dart:convert';

import 'package:copywise/src/models/snippet_category.dart';
import 'package:copywise/src/providers/copywise_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('CopyWiseController dashboard stats, JSON integrity & search', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('updates dashboard stats, streak, last read chapter, and missed concept',
        () async {
      final controller = CopyWiseController();
      await controller.load();

      expect(controller.completedLessonsCount, 0);
      expect(controller.averageQuizScorePercent, 0);
      expect(controller.studyStreakDays, 0);
      expect(controller.lastReadLesson, isNull);
      expect(controller.topMissedQuizQuestion, isNull);

      final firstLesson = controller.lessons.first;
      await controller.toggleLessonCompleted(firstLesson.id);
      await controller.toggleLessonBookmark(firstLesson.id);

      expect(controller.completedLessonsCount, 1);
      expect(controller.studyStreakDays, 1);
      expect(controller.lastReadLesson?.id, firstLesson.id);
      expect(controller.savedBookmarksCount, greaterThanOrEqualTo(1));

      await controller.recordQuizResult(5);
      await controller.recordQuizResult(7);
      expect(controller.quizAttempts, 2);
      expect(controller.bestQuizScore, 7);
      expect(controller.averageQuizScorePercent, greaterThan(0));

      final question = controller.quizQuestions.first;
      await controller.recordMissedQuizQuestion(question.id);
      await controller.recordMissedQuizQuestion(question.id);
      expect(controller.topMissedQuizQuestion?.id, question.id);
      expect(controller.topMissedCount, 2);
    });

    test('round-trips full JSON export/import and rejects invalid JSON',
        () async {
      final controller = CopyWiseController();
      await controller.load();

      await controller.updateUserProfile(
        displayName: 'Vaishnav',
        role: 'BSc IT',
        goal: 'Ace copyright ethics',
      );
      final lesson = controller.lessons.first;
      await controller.toggleLessonCompleted(lesson.id);
      await controller.toggleLessonBookmark(lesson.id);
      await controller.toggleChecklistItem('attr-creator');
      await controller.recordQuizResult(6);
      await controller.addSnippet(
        title: 'Custom Citation Note',
        content: 'Always cite {{author}}',
        category: SnippetCategory.general,
      );

      final exported = controller.exportSnippetsAsJson();
      final decoded = jsonDecode(exported) as Map<String, dynamic>;
      expect(decoded['offlineOnly'], isTrue);
      expect(decoded['userProfile'], isA<Map<String, dynamic>>());
      expect(decoded['completedLessonIds'], contains(lesson.id));
      expect(decoded['checkedChecklistIds'], contains('attr-creator'));

      // Invalid JSON returns descriptive error string
      expect(await controller.importBackupFromJson('{bad json'), isNotNull);
      expect(await controller.importBackupFromJson('[]'), isNotNull);

      // Reset progress then import backup back
      await controller.resetCurrentProfileProgress();
      expect(controller.completedLessonsCount, 0);
      expect(controller.quizAttempts, 0);
      expect(controller.checkedChecklistIds, isEmpty);

      final importError = await controller.importBackupFromJson(exported);
      expect(importError, isNull);
      expect(controller.userProfile.displayName, 'Vaishnav');
      expect(controller.completedLessonsCount, 1);
      expect(controller.quizAttempts, 1);
      expect(controller.checkedChecklistIds, contains('attr-creator'));
      expect(
        controller.allSnippets.any((s) => s.title == 'Custom Citation Note'),
        isTrue,
      );
    });

    test('filters lessons by topic and reference cards by search and status tag',
        () async {
      final controller = CopyWiseController();
      await controller.load();

      controller.setSelectedLessonTopic('Fair Use');
      expect(
        controller.filteredLessons.every((l) => l.category == 'Fair Use'),
        isTrue,
      );
      expect(controller.filteredLessons, isNotEmpty);

      controller.setSelectedLessonTopic('All');
      controller.setSearchQuery('fair use');
      expect(
        controller.filteredLessons
            .any((l) => l.title.toLowerCase().contains('fair use')),
        isTrue,
      );

      controller.setSearchQuery('');
      controller.setSelectedStatusTag('SAFE');
      expect(
        controller.filteredSnippets.every(
          (s) =>
              s.title.toUpperCase().contains('[SAFE]') ||
              s.content.toUpperCase().contains('STATUS: SAFE'),
        ),
        isTrue,
      );
    });
  });
}
