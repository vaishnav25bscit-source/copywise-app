import 'dart:convert';

class CopyHistoryEntry {
  const CopyHistoryEntry({
    required this.id,
    this.snippetId,
    required this.title,
    required this.content,
    required this.copiedAt,
  });

  final String id;
  final String? snippetId;
  final String title;
  final String content;
  final DateTime copiedAt;

  Map<String, dynamic> toMap() => {
        'id': id,
        'snippetId': snippetId,
        'title': title,
        'content': content,
        'copiedAt': copiedAt.toIso8601String(),
      };

  factory CopyHistoryEntry.fromMap(Map<String, dynamic> map) {
    return CopyHistoryEntry(
      id: map['id'] as String? ?? '',
      snippetId: map['snippetId'] as String?,
      title: map['title'] as String? ?? 'Copied text',
      content: map['content'] as String? ?? '',
      copiedAt: DateTime.tryParse(map['copiedAt'] as String? ?? '') ?? DateTime.now(),
    );
  }

  String toJson() => jsonEncode(toMap());

  factory CopyHistoryEntry.fromJson(String source) =>
      CopyHistoryEntry.fromMap(jsonDecode(source) as Map<String, dynamic>);
}
