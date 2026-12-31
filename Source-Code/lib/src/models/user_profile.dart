import 'dart:convert';

import 'snippet_category.dart';

class UserProfile {
  const UserProfile({
    required this.displayName,
    required this.role,
    required this.goal,
    this.dailyTarget = 3,
    this.preferredCategory = SnippetCategory.general,
    required this.updatedAt,
  });

  final String displayName;
  final String role;
  final String goal;
  final int dailyTarget;
  final SnippetCategory preferredCategory;
  final DateTime updatedAt;

  factory UserProfile.defaults() => UserProfile(
        displayName: 'CopyWise Learner',
        role: 'Student & Builder',
        goal: 'Master clear, reusable copywriting templates',
        dailyTarget: 3,
        preferredCategory: SnippetCategory.general,
        updatedAt: DateTime.now(),
      );

  UserProfile copyWith({
    String? displayName,
    String? role,
    String? goal,
    int? dailyTarget,
    SnippetCategory? preferredCategory,
    DateTime? updatedAt,
  }) {
    return UserProfile(
      displayName: displayName ?? this.displayName,
      role: role ?? this.role,
      goal: goal ?? this.goal,
      dailyTarget: dailyTarget ?? this.dailyTarget,
      preferredCategory: preferredCategory ?? this.preferredCategory,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() => {
        'displayName': displayName,
        'role': role,
        'goal': goal,
        'dailyTarget': dailyTarget,
        'preferredCategory': preferredCategory.name,
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      displayName: map['displayName'] as String? ?? 'CopyWise Learner',
      role: map['role'] as String? ?? 'Student & Builder',
      goal: map['goal'] as String? ?? 'Master clear, reusable copywriting templates',
      dailyTarget: (map['dailyTarget'] as num?)?.toInt() ?? 3,
      preferredCategory: SnippetCategory.fromName(map['preferredCategory'] as String?),
      updatedAt: DateTime.tryParse(map['updatedAt'] as String? ?? '') ?? DateTime.now(),
    );
  }

  String toJson() => jsonEncode(toMap());

  factory UserProfile.fromJson(String source) =>
      UserProfile.fromMap(jsonDecode(source) as Map<String, dynamic>);
}
