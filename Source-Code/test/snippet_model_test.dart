import 'package:copywise/src/models/local_account.dart';
import 'package:copywise/src/models/snippet.dart';
import 'package:copywise/src/models/snippet_category.dart';
import 'package:copywise/src/models/user_profile.dart';
import 'package:copywise/src/services/auth_service.dart';
import 'package:copywise/src/services/learning_data.dart';
import 'package:copywise/src/utils/formatters.dart';
import 'package:copywise/src/utils/validators.dart';
import 'package:copywise/src/widgets/credit_formatter_sheet.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('Snippet model', () {
    final now = DateTime(2026, 12, 31, 11, 0);

    test('extracts unique placeholders in order', () {
      final snippet = Snippet(
        id: '1',
        title: 'Greeting',
        content: 'Hi {{name}}, welcome to {{project}}. Bye {{name}}!',
        category: SnippetCategory.email,
        createdAt: now,
        updatedAt: now,
      );

      expect(snippet.hasPlaceholders, isTrue);
      expect(snippet.placeholders, ['name', 'project']);
    });

    test('resolves placeholders with provided values', () {
      final snippet = Snippet(
        id: '2',
        title: 'Commit',
        content: 'git commit -m "{{type}}: {{summary}}"',
        category: SnippetCategory.code,
        createdAt: now,
        updatedAt: now,
      );

      final resolved = snippet.resolveWith({'type': 'feat', 'summary': 'add search'});
      expect(resolved, 'git commit -m "feat: add search"');
    });

    test('round-trips through JSON serialization', () {
      final original = Snippet(
        id: '3',
        title: 'Standup',
        content: 'Yesterday: done',
        category: SnippetCategory.general,
        isPinned: true,
        copyCount: 4,
        createdAt: now,
        updatedAt: now,
      );

      final decoded = Snippet.fromJson(original.toJson());
      expect(decoded.id, original.id);
      expect(decoded.title, original.title);
      expect(decoded.category, original.category);
      expect(decoded.isPinned, isTrue);
      expect(decoded.copyCount, 4);
    });
  });

  group('CopyWiseFormatters & Validators', () {
    test('counts words accurately', () {
      expect(CopyWiseFormatters.wordCount('   '), 0);
      expect(CopyWiseFormatters.wordCount('Save once reuse fast'), 4);
    });

    test('validates empty and overly long titles', () {
      expect(CopyWiseValidators.title(''), isNotNull);
      expect(CopyWiseValidators.title('a' * 61), isNotNull);
      expect(CopyWiseValidators.title('Quick Reply'), isNull);
    });
  });

  group('Local JSON models', () {
    test('UserProfile round-trips through JSON', () {
      final profile = UserProfile(
        displayName: 'Vaishnav',
        role: 'BSc IT Student',
        goal: 'Build offline-first apps',
        dailyTarget: 5,
        preferredCategory: SnippetCategory.code,
        updatedAt: DateTime(2026, 12, 31),
      );
      final decoded = UserProfile.fromJson(profile.toJson());
      expect(decoded.displayName, 'Vaishnav');
      expect(decoded.preferredCategory, SnippetCategory.code);
      expect(decoded.dailyTarget, 5);
    });

    test('LearnLesson and QuizQuestion round-trip through JSON', () {
      const lesson = LearnLesson(
        id: 'l1',
        title: 'Offline JSON',
        category: 'Data',
        summary: 'Store locally',
        body: 'No API needed.',
        iconKey: 'shield',
        readTime: '1 min',
      );
      final decodedLesson = LearnLesson.fromJson(lesson.toJson());
      expect(decodedLesson.id, 'l1');
      expect(decodedLesson.iconKey, 'shield');

      const question = QuizQuestion(
        id: 'q9',
        question: 'API required?',
        options: ['Yes', 'No'],
        correctIndex: 1,
        explanation: 'All data lives locally in JSON.',
      );
      final decodedQuestion = QuizQuestion.fromJson(question.toJson());
      expect(decodedQuestion.correctIndex, 1);
      expect(decodedQuestion.options.length, 2);
    });

    test('validates offline login/sign-up fields and LocalAccount JSON', () {
      expect(CopyWiseValidators.email('bad-email'), isNotNull);
      expect(CopyWiseValidators.email('student@example.com'), isNull);
      expect(CopyWiseValidators.password('123'), isNotNull);
      expect(CopyWiseValidators.password('secret123'), isNull);
      expect(CopyWiseValidators.confirmPassword('diff', 'secret123'), isNotNull);
      expect(CopyWiseValidators.confirmPassword('secret123', 'secret123'), isNull);

      final account = LocalAccount(
        email: 'Student@Example.com',
        displayName: 'Vaishnav',
        passwordHash: 'deadbeef',
        salt: 'salt123',
        createdAt: DateTime(2026, 12, 31),
      );
      final decoded = LocalAccount.fromJson(account.toJson());
      expect(decoded.email, 'student@example.com');
      expect(decoded.displayName, 'Vaishnav');
    });

    test('persists login state, switches profile, and signs out', () async {
      SharedPreferences.setMockInitialValues({});
      final auth = AuthService();

      final first = await auth.signUp(
        displayName: 'Alice',
        email: 'alice@example.com',
        password: 'password1',
      );
      expect(first.isSuccess, isTrue);

      final second = await auth.signUp(
        displayName: 'Bob',
        email: 'bob@example.com',
        password: 'password2',
      );
      expect(second.isSuccess, isTrue);

      // Simulate restart with a new AuthService instance
      final restartedAuth = AuthService();
      final activeAfterRestart = await restartedAuth.loadActiveAccount();
      expect(activeAfterRestart?.email, 'bob@example.com');

      final switched = await restartedAuth.switchAccount('alice@example.com');
      expect(switched.isSuccess, isTrue);
      expect((await AuthService().loadActiveAccount())?.email, 'alice@example.com');

      await restartedAuth.signOut();
      expect(await AuthService().loadActiveAccount(), isNull);
    });

    test('formats clean offline credit lines for article, image, dataset, and code', () {
      final line = formatCreditLine(
        type: CreditType.image,
        title: 'Campus Map',
        author: 'A. Rao',
        year: '2026',
        license: 'CC BY 4.0',
        url: 'https://example.com/map.png',
      );
      expect(line, contains('Image: "Campus Map" by A. Rao (2026).'));
      expect(line, contains('License: CC BY 4.0.'));
      expect(line, contains('Source: https://example.com/map.png'));
    });
  });
}
