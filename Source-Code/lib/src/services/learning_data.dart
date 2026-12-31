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
    id: 'lesson-originality',
    title: 'Originality in Student Work',
    category: 'Copyright',
    summary:
        'Your work must be independently created with a spark of creativity to earn protection.',
    body:
        'College example: Two classmates both write a lab report on sorting algorithms. As long as each writes their own explanation, diagrams, and code without copying the other, both reports are original and separately protected. Simply re-typing a textbook definition word-for-word is not original.',
    iconKey: 'shield',
    readTime: '2 min',
  ),
  LearnLesson(
    id: 'lesson-fixation',
    title: 'Fixation: Ideas Must Be Saved',
    category: 'Copyright',
    summary:
        'Copyright begins only after an idea is recorded in a lasting physical or digital form.',
    body:
        'College example: Pitching a project idea out loud in the cafeteria is not yet fixed. The moment you type the outline in a doc, sketch the UI in your notebook, save your Flutter code, or record the presentation video, it is fixed — and automatic copyright protection starts.',
    iconKey: 'data_object',
    readTime: '2 min',
  ),
  LearnLesson(
    id: 'lesson-exclusive-rights',
    title: 'Exclusive Rights of Creators',
    category: 'Copyright',
    summary:
        'Creators decide who can copy, share, adapt, display, or perform their work.',
    body:
        'College example: When you design an original poster for your college tech fest, you hold the exclusive right to print copies, post it online, or allow edits. If another club wants to remix your poster for a different event, they should ask your permission first.',
    iconKey: 'label',
    readTime: '2 min',
  ),
  LearnLesson(
    id: 'lesson-moral-rights',
    title: 'Moral Rights & Proper Credit',
    category: 'Copyright',
    summary:
        "Protects a creator's right to be named as author and prevent harmful distortion.",
    body:
        'College example: You wrote the opening poem for the college magazine. Moral rights mean your name should stay attached as the author (attribution) and nobody should alter your poem in a way that damages your reputation (integrity). Educational use only, not legal advice.',
    iconKey: 'bookmark',
    readTime: '2 min',
  ),
  LearnLesson(
    id: 'lesson-public-domain-cc',
    title: 'Public Domain & Creative Commons Guide',
    category: 'Licensing',
    summary:
        'Know what you can freely reuse under Public Domain, CC0, CC BY, CC BY-SA, CC BY-NC, and CC BY-ND.',
    body:
        'Public Domain: Works whose copyright has expired or been waived. Anyone can copy, modify, or share them for free — though giving credit is still great academic practice.\n\n'
        'CC0 (No Rights Reserved): Creators dedicate the work to the public domain. Free to use, remix, and share even commercially without asking.\n\n'
        'CC BY (Attribution): Free to copy, edit, and share — even commercially — as long as you give clear credit to the original creator.\n\n'
        'CC BY-SA (ShareAlike): Like CC BY, give credit — and if you remix or build on the work, you must share your new version under the same CC BY-SA license.\n\n'
        'CC BY-NC (NonCommercial): Give credit, and use or remix only for non-commercial purposes (great for class projects, not paid products).\n\n'
        'CC BY-ND (NoDerivatives): Give credit, and share the work only as-is without editing, cropping, or remixing it. Educational use only, not legal advice.',
    iconKey: 'label',
    readTime: '3 min',
  ),
  LearnLesson(
    id: 'lesson-fair-use-study',
    title: 'Educational Fair Use for Assignments & Study',
    category: 'Fair Use',
    summary:
        'A concise guide to quoting, summarizing, and analyzing copyrighted works responsibly in class.',
    body:
        'Educational fair use lets students quote or reference limited parts of copyrighted works for learning, research, criticism, or commentary — without replacing the original work.\n\n'
        'The 4 quick factors to weigh:\n'
        '1. Purpose: Non-profit study, critique, or adding your own analysis favors fair use.\n'
        '2. Nature: Factual or published sources are generally easier to reference than unpublished creative works.\n'
        '3. Amount: Use only the short excerpt, chart, or quote you truly need — never copy whole chapters.\n'
        '4. Market effect: Your reuse should not hurt sales or act as a substitute for buying the original.\n\n'
        "Quick rule of thumb: Always cite the source clearly, keep excerpts brief, and check your college's academic integrity policy. Educational use only, not legal advice.",
    iconKey: 'shield',
    readTime: '2 min',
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
  QuizQuestion(
    id: 'q6',
    question:
        'Scenario: You find a diagram online with a CC BY 4.0 license and put it in your college slides. What must you do?',
    options: [
      'Nothing, all online diagrams are free to reuse',
      'Credit the creator, title, source link, and CC BY 4.0 license',
      "Remove the author's watermark so the slide looks clean",
      'Wait 10 years before presenting it',
    ],
    correctIndex: 1,
    explanation:
        'CC BY allows reuse in presentations as long as you give proper attribution to the creator and license.',
  ),
  QuizQuestion(
    id: 'q7',
    question:
        'Scenario: A classmate posts their assignment code on GitHub with no license file. Can you copy it into your app?',
    options: [
      'Yes, public GitHub code is always public domain',
      'No — without a license, it is protected by default; ask permission first',
      'Yes, if you rename the variables',
      'Yes, as long as you submit it before them',
    ],
    correctIndex: 1,
    explanation:
        "Code published without a license remains 'all rights reserved' by default, so you need the author's permission.",
  ),
];
