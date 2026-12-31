import 'dart:convert';

import 'snippet_category.dart';

class Snippet {
  Snippet({
    required this.id,
    required this.title,
    required this.content,
    required this.category,
    this.isPinned = false,
    this.copyCount = 0,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String title;
  final String content;
  final SnippetCategory category;
  final bool isPinned;
  final int copyCount;
  final DateTime createdAt;
  final DateTime updatedAt;

  static final RegExp _placeholderPattern = RegExp(r'\{\{\s*([a-zA-Z0-9_ -]+?)\s*\}\}');

  /// Extracts unique `{{placeholder}}` variable names in order of appearance.
  List<String> get placeholders {
    final seen = <String>{};
    final result = <String>[];
    for (final match in _placeholderPattern.allMatches(content)) {
      final name = match.group(1)?.trim();
      if (name != null && name.isNotEmpty && seen.add(name)) {
        result.add(name);
      }
    }
    return result;
  }

  bool get hasPlaceholders => placeholders.isNotEmpty;

  /// Replaces each `{{placeholder}}` with the corresponding value from [values].
  String resolveWith(Map<String, String> values) {
    return content.replaceAllMapped(_placeholderPattern, (match) {
      final key = match.group(1)?.trim() ?? '';
      final replacement = values[key];
      if (replacement == null || replacement.isEmpty) {
        return match.group(0) ?? '';
      }
      return replacement;
    });
  }

  Snippet copyWith({
    String? id,
    String? title,
    String? content,
    SnippetCategory? category,
    bool? isPinned,
    int? copyCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Snippet(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      category: category ?? this.category,
      isPinned: isPinned ?? this.isPinned,
      copyCount: copyCount ?? this.copyCount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'content': content,
        'category': category.name,
        'isPinned': isPinned,
        'copyCount': copyCount,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory Snippet.fromMap(Map<String, dynamic> map) {
    final now = DateTime.now();
    return Snippet(
      id: map['id'] as String? ?? '',
      title: map['title'] as String? ?? 'Untitled',
      content: map['content'] as String? ?? '',
      category: SnippetCategory.fromName(map['category'] as String?),
      isPinned: map['isPinned'] as bool? ?? false,
      copyCount: (map['copyCount'] as num?)?.toInt() ?? 0,
      createdAt: DateTime.tryParse(map['createdAt'] as String? ?? '') ?? now,
      updatedAt: DateTime.tryParse(map['updatedAt'] as String? ?? '') ?? now,
    );
  }

  String toJson() => jsonEncode(toMap());

  factory Snippet.fromJson(String source) =>
      Snippet.fromMap(jsonDecode(source) as Map<String, dynamic>);
}
