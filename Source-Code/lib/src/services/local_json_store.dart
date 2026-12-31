import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/snippet.dart';
import '../models/snippet_category.dart';
import '../models/user_profile.dart';
import 'learning_data.dart';
import 'seed_data.dart';

/// Loads bundled local JSON datasets with zero network or API calls.
class LocalJsonStore {
  const LocalJsonStore();

  static const String userProfileAsset = 'assets/data/user_profile.json';
  static const String lessonsAsset = 'assets/data/lessons.json';
  static const String examplesAsset = 'assets/data/examples.json';
  static const String quizAsset = 'assets/data/quiz.json';

  Future<UserProfile> loadDefaultProfile() async {
    try {
      final raw = await rootBundle.loadString(userProfileAsset);
      return UserProfile.fromJson(raw);
    } catch (_) {
      return UserProfile.defaults();
    }
  }

  Future<List<LearnLesson>> loadLessons() async {
    try {
      final raw = await rootBundle.loadString(lessonsAsset);
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(LearnLesson.fromMap)
          .toList(growable: false);
    } catch (_) {
      return kLearnLessons;
    }
  }

  Future<List<Snippet>> loadExamples() async {
    try {
      final raw = await rootBundle.loadString(examplesAsset);
      final decoded = jsonDecode(raw) as List<dynamic>;
      final now = DateTime.now();
      return decoded.whereType<Map<String, dynamic>>().map((map) {
        return Snippet(
          id: map['id'] as String? ?? 'ex-${now.microsecondsSinceEpoch}',
          title: map['title'] as String? ?? 'Untitled example',
          content: map['content'] as String? ?? '',
          category: SnippetCategory.fromName(map['category'] as String?),
          isPinned: map['isPinned'] as bool? ?? false,
          copyCount: (map['copyCount'] as num?)?.toInt() ?? 0,
          createdAt: now,
          updatedAt: now,
        );
      }).toList(growable: false);
    } catch (_) {
      return buildSeedSnippets();
    }
  }

  Future<List<QuizQuestion>> loadQuizQuestions() async {
    try {
      final raw = await rootBundle.loadString(quizAsset);
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(QuizQuestion.fromMap)
          .toList(growable: false);
    } catch (_) {
      return kQuizQuestions;
    }
  }
}
