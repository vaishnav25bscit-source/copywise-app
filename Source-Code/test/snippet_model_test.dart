import 'package:copywise/src/models/snippet.dart';
import 'package:copywise/src/models/snippet_category.dart';
import 'package:copywise/src/utils/formatters.dart';
import 'package:copywise/src/utils/validators.dart';
import 'package:flutter_test/flutter_test.dart';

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
}
