import 'dart:convert';

import 'package:material_ui/material_ui.dart';

IconData _iconFromKey(String key) {
  return switch (key) {
    'data_object' => Icons.data_object_rounded,
    'label' => Icons.label_outline_rounded,
    'bookmark' => Icons.bookmark_outline_rounded,
    'shield' => Icons.shield_outlined,
    'download' => Icons.download_outlined,
    _ => Icons.menu_book_outlined,
  };
}

class LearnLesson {
  const LearnLesson({
    required this.id,
    required this.title,
    required this.category,
    required this.summary,
    required this.body,
    required this.iconKey,
    required this.readTime,
  });

  final String id;
  final String title;
  final String category;
  final String summary;
  final String body;
  final String iconKey;
  final String readTime;

  IconData get icon => _iconFromKey(iconKey);

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'category': category,
        'summary': summary,
        'body': body,
        'iconKey': iconKey,
        'readTime': readTime,
      };

  factory LearnLesson.fromMap(Map<String, dynamic> map) {
    return LearnLesson(
      id: map['id'] as String? ?? '',
      title: map['title'] as String? ?? 'Untitled lesson',
      category: map['category'] as String? ?? 'General',
      summary: map['summary'] as String? ?? '',
      body: map['body'] as String? ?? '',
      iconKey: map['iconKey'] as String? ?? 'menu_book',
      readTime: map['readTime'] as String? ?? '1 min',
    );
  }

  String toJson() => jsonEncode(toMap());

  factory LearnLesson.fromJson(String source) =>
      LearnLesson.fromMap(jsonDecode(source) as Map<String, dynamic>);
}

class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  Map<String, dynamic> toMap() => {
        'id': id,
        'question': question,
        'options': options,
        'correctIndex': correctIndex,
        'explanation': explanation,
      };

  factory QuizQuestion.fromMap(Map<String, dynamic> map) {
    final rawOptions = (map['options'] as List<dynamic>? ?? const [])
        .map((e) => e.toString())
        .toList(growable: false);
    return QuizQuestion(
      id: map['id'] as String? ?? '',
      question: map['question'] as String? ?? '',
      options: rawOptions,
      correctIndex: (map['correctIndex'] as num?)?.toInt() ?? 0,
      explanation: map['explanation'] as String? ?? '',
    );
  }

  String toJson() => jsonEncode(toMap());

  factory QuizQuestion.fromJson(String source) =>
      QuizQuestion.fromMap(jsonDecode(source) as Map<String, dynamic>);
}

const List<LearnLesson> kLearnLessons = [
  LearnLesson(
    id: 'lesson-copyright-basics',
    title: 'Copyright Basics: Idea vs Expression',
    category: 'Copyright',
    summary:
        'Learn what copyright protects, why ideas are free, and how student work is automatically protected.',
    body:
        'What copyright is: Copyright is a legal right that gives creators control over how their original works — such as essays, source code, drawings, slides, photos, and music — are copied, shared, or adapted.\n\n'
        'Idea vs expression: Copyright never protects a raw idea, fact, concept, or math formula. It protects the specific expression you create — the exact words you write, the code you structure, or the design you draw. Two students can build apps around the same idea, as long as each creates original code and text.\n\n'
        'Automatic protection for student work: In most countries, your original work is protected automatically the moment you fix it in a tangible or digital form (like saving a file or writing in a notebook). You do not need to publish it or add a © symbol for basic copyright to apply. Educational use only, not legal advice.',
    iconKey: 'shield',
    readTime: '3 min',
  ),
  LearnLesson(
    id: 'lesson-placeholders',
    title: 'Using {{placeholder}} Templates',
    category: 'Templates',
    summary: 'Turn any static message into a reusable fill-in-the-blank template.',
    body:
        'Wrap variable words in double curly braces like {{name}} or {{topic}}. Whenever you tap Copy, CopyWise opens a quick sheet so you can fill in each value before it hits your clipboard.',
    iconKey: 'data_object',
    readTime: '2 min',
  ),
  LearnLesson(
    id: 'lesson-categories',
    title: 'Organizing With Categories',
    category: 'Workflow',
    summary: 'Group emails, commands, prompts, and addresses for faster lookup.',
    body:
        'Assign every snippet to a clear category in the editor. Use the Reference tab chips alongside the top search bar to filter dozens of snippets in seconds.',
    iconKey: 'label',
    readTime: '2 min',
  ),
  LearnLesson(
    id: 'lesson-pinning',
    title: 'Pinning & Bookmarks',
    category: 'Speed',
    summary: 'Keep your most-used snippets and study guides one tap away.',
    body:
        'Tap the pin icon on any snippet or the bookmark icon on any lesson. Pinned items appear on Dashboard and everything saved collects together in the Bookmarks tab.',
    iconKey: 'bookmark',
    readTime: '1 min',
  ),
  LearnLesson(
    id: 'lesson-privacy',
    title: 'Offline-First Privacy Habits',
    category: 'Safety',
    summary: 'Understand what stays local and what to avoid saving as plain text.',
    body:
        'CopyWise stores all user profiles, lessons, examples, and quiz results locally in JSON on your device only. Avoid storing sensitive passwords, banking PINs, or API secrets in plain snippets.',
    iconKey: 'shield',
    readTime: '2 min',
  ),
  LearnLesson(
    id: 'lesson-backup',
    title: 'Backing Up Your Local JSON',
    category: 'Maintenance',
    summary: 'Export a clean JSON snapshot of your profile, snippets, and progress anytime.',
    body:
        'Open Settings and tap Export full JSON backup to copy your complete local dataset as formatted JSON. No cloud login or external API is needed.',
    iconKey: 'download',
    readTime: '1 min',
  ),
];

const List<QuizQuestion> kQuizQuestions = [
  QuizQuestion(
    id: 'q1',
    question: 'Which syntax creates a fillable variable in a CopyWise snippet?',
    options: ['[name]', '{{name}}', '<name>', '\$name'],
    correctIndex: 1,
    explanation: 'Double curly braces like {{name}} are automatically detected when copying.',
  ),
  QuizQuestion(
    id: 'q2',
    question: 'Where are CopyWise profile, lessons, examples, and quiz data stored?',
    options: [
      'A public cloud server',
      'Locally in JSON on your device only',
      'Inside email drafts',
      'Only in temporary RAM',
    ],
    correctIndex: 1,
    explanation: 'CopyWise is offline-first and stores all data locally in JSON with zero APIs needed.',
  ),
  QuizQuestion(
    id: 'q3',
    question: 'What happens when you tap Pin on a snippet?',
    options: [
      'It deletes the snippet after copying',
      'It appears on Dashboard and Bookmarks for quick access',
      'It locks the app with a password',
      'It sends the snippet to another device',
    ],
    correctIndex: 1,
    explanation: 'Pinned snippets stay prioritized on Dashboard, Reference, and Bookmarks.',
  ),
  QuizQuestion(
    id: 'q4',
    question: 'Which type of information should you avoid saving in plain snippets?',
    options: [
      'Meeting standup templates',
      'Git commit message formats',
      'Passwords and private banking PINs',
      'Friendly follow-up emails',
    ],
    correctIndex: 2,
    explanation: 'Keep sensitive secrets and credentials in a dedicated password manager.',
  ),
  QuizQuestion(
    id: 'q5',
    question: "Why should you always add proper attribution when reusing someone else's work?",
    options: [
      'To make the text longer',
      'To credit the original creator and follow copyright ethics',
      'To hide where the idea came from',
      'It is never needed for educational projects',
    ],
    correctIndex: 1,
    explanation: 'Proper citation credits the creator and helps avoid plagiarism.',
  ),
];
