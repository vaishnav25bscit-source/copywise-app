import 'package:material_ui/material_ui.dart';

class LearnLesson {
  const LearnLesson({
    required this.id,
    required this.title,
    required this.category,
    required this.summary,
    required this.body,
    required this.icon,
    required this.readTime,
  });

  final String id;
  final String title;
  final String category;
  final String summary;
  final String body;
  final IconData icon;
  final String readTime;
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
}

const List<LearnLesson> kLearnLessons = [
  LearnLesson(
    id: 'lesson-placeholders',
    title: 'Using {{placeholder}} Templates',
    category: 'Templates',
    summary: 'Turn any static message into a reusable fill-in-the-blank template.',
    body:
        'Wrap variable words in double curly braces like {{name}} or {{topic}}. Whenever you tap Copy, CopyWise opens a quick sheet so you can fill in each value before it hits your clipboard.',
    icon: Icons.data_object_rounded,
    readTime: '2 min',
  ),
  LearnLesson(
    id: 'lesson-categories',
    title: 'Organizing With Categories',
    category: 'Workflow',
    summary: 'Group emails, commands, prompts, and addresses for faster lookup.',
    body:
        'Assign every snippet to a clear category in the editor. Use the Reference tab chips alongside the top search bar to filter dozens of snippets in seconds.',
    icon: Icons.label_outline_rounded,
    readTime: '2 min',
  ),
  LearnLesson(
    id: 'lesson-pinning',
    title: 'Pinning & Bookmarks',
    category: 'Speed',
    summary: 'Keep your most-used snippets and study guides one tap away.',
    body:
        'Tap the pin icon on any snippet or the bookmark icon on any lesson. Pinned items appear on Dashboard and everything saved collects together in the Bookmarks tab.',
    icon: Icons.bookmark_outline_rounded,
    readTime: '1 min',
  ),
  LearnLesson(
    id: 'lesson-privacy',
    title: 'Offline-First Privacy Habits',
    category: 'Safety',
    summary: 'Understand what stays local and what to avoid saving as plain text.',
    body:
        'CopyWise stores all snippets and copy history on your device only. Avoid storing sensitive passwords, banking PINs, or API secrets in general snippet libraries.',
    icon: Icons.shield_outlined,
    readTime: '2 min',
  ),
  LearnLesson(
    id: 'lesson-backup',
    title: 'Backing Up Your Library',
    category: 'Maintenance',
    summary: 'Export a clean JSON copy of your snippets anytime from Settings.',
    body:
        'Open Settings and tap "Export snippets as JSON" to copy your full library as formatted JSON. Store that backup safely when switching devices.',
    icon: Icons.download_outlined,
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
    question: 'Where are CopyWise snippets and copy history stored?',
    options: [
      'A public cloud server',
      'Locally on your device only',
      'Inside email drafts',
      'Only in temporary RAM',
    ],
    correctIndex: 1,
    explanation: 'CopyWise is offline-first and saves data locally via shared_preferences.',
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
];
