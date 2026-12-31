import '../models/snippet.dart';
import '../models/snippet_category.dart';

List<Snippet> buildSeedSnippets() {
  final now = DateTime.now();
  return [
    Snippet(
      id: 'seed-follow-up',
      title: 'Quick Follow-Up Email',
      content:
          'Hi {{name}},\n\nJust following up on {{topic}}. Let me know if you need anything else from my side.\n\nBest regards,\n{{sender}}',
      category: SnippetCategory.email,
      isPinned: true,
      copyCount: 6,
      createdAt: now.subtract(const Duration(days: 5)),
      updatedAt: now.subtract(const Duration(hours: 6)),
    ),
    Snippet(
      id: 'seed-git-commit',
      title: 'Git Conventional Commit',
      content: 'git add .\ngit commit -m "{{type}}({{scope}}): {{summary}}"\ngit push origin main',
      category: SnippetCategory.code,
      isPinned: true,
      copyCount: 9,
      createdAt: now.subtract(const Duration(days: 4)),
      updatedAt: now.subtract(const Duration(hours: 3)),
    ),
    Snippet(
      id: 'seed-bio-intro',
      title: 'Short Networking Intro',
      content:
          "Hi! I'm {{name}}, a developer focused on building clean, offline-first mobile apps with Flutter.",
      category: SnippetCategory.social,
      isPinned: false,
      copyCount: 2,
      createdAt: now.subtract(const Duration(days: 3)),
      updatedAt: now.subtract(const Duration(days: 1)),
    ),
    Snippet(
      id: 'seed-prompt-review',
      title: 'Code Review Prompt',
      content:
          'Review this {{language}} snippet for edge cases, readability, and performance. Suggest concise improvements:\n\n{{code}}',
      category: SnippetCategory.prompts,
      isPinned: true,
      copyCount: 4,
      createdAt: now.subtract(const Duration(days: 2)),
      updatedAt: now.subtract(const Duration(hours: 10)),
    ),
    Snippet(
      id: 'seed-shipping',
      title: 'Delivery Address Template',
      content: '{{recipient}}\n{{street}}\n{{city}}, {{postal_code}}\nPhone: {{phone}}',
      category: SnippetCategory.address,
      isPinned: false,
      copyCount: 1,
      createdAt: now.subtract(const Duration(days: 1)),
      updatedAt: now.subtract(const Duration(hours: 20)),
    ),
    Snippet(
      id: 'seed-meeting-notes',
      title: 'Daily Standup Update',
      content: 'Yesterday: {{done}}\nToday: {{next}}\nBlockers: {{blockers}}',
      category: SnippetCategory.general,
      isPinned: false,
      copyCount: 3,
      createdAt: now.subtract(const Duration(hours: 18)),
      updatedAt: now.subtract(const Duration(hours: 2)),
    ),
  ];
}
