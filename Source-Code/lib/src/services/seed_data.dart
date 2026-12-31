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
    Snippet(
      id: 'ex-code-mit',
      title: '[CHECK LICENSE] MIT-Licensed Code Helper',
      content:
          'Type: Code | Status: CHECK LICENSE\nUsing a helper function from an MIT-licensed GitHub repo in your college app. Keep the original copyright notice and MIT license text in your project.',
      category: SnippetCategory.code,
      isPinned: false,
      copyCount: 0,
      createdAt: now,
      updatedAt: now,
    ),
    Snippet(
      id: 'ex-code-own',
      title: '[SAFE] Your Own Lab Algorithm',
      content:
          'Type: Code | Status: SAFE\nCode you wrote independently for a data structures assignment. You own the expression automatically once saved.',
      category: SnippetCategory.code,
      isPinned: false,
      copyCount: 0,
      createdAt: now,
      updatedAt: now,
    ),
    Snippet(
      id: 'ex-code-closed',
      title: '[NEEDS PERMISSION] Private Classmate Repo',
      content:
          "Type: Code | Status: NEEDS PERMISSION\nA GitHub repo with no license file is 'all rights reserved' by default. Ask the author before copying their code into your project.",
      category: SnippetCategory.code,
      isPinned: false,
      copyCount: 0,
      createdAt: now,
      updatedAt: now,
    ),
    Snippet(
      id: 'ex-slides-cc0',
      title: '[SAFE] CC0 Presentation Background',
      content:
          'Type: Slides | Status: SAFE\nUsing a CC0 public-domain geometric background on your seminar slide deck. Free to copy, edit, and present without restriction.',
      category: SnippetCategory.general,
      isPinned: false,
      copyCount: 0,
      createdAt: now,
      updatedAt: now,
    ),
    Snippet(
      id: 'ex-slides-ccby',
      title: '[CHECK LICENSE] CC BY Chart in Slides',
      content:
          'Type: Slides | Status: CHECK LICENSE\nEmbedding an infographic licensed under CC BY 4.0 in a presentation. Add creator name, title, source link, and license note on the slide.',
      category: SnippetCategory.general,
      isPinned: false,
      copyCount: 0,
      createdAt: now,
      updatedAt: now,
    ),
    Snippet(
      id: 'ex-slides-textbook',
      title: '[NEEDS PERMISSION] Full Textbook Slide Pack',
      content:
          "Type: Slides | Status: NEEDS PERMISSION\nUploading a publisher's full commercial slide deck to a public student drive. Ask permission or link students to the official source.",
      category: SnippetCategory.general,
      isPinned: false,
      copyCount: 0,
      createdAt: now,
      updatedAt: now,
    ),
    Snippet(
      id: 'ex-image-photo',
      title: '[SAFE] Original Campus Photo You Took',
      content:
          "Type: Image | Status: SAFE\nA photo you personally snapped on campus for your club poster. Be mindful of people's privacy, but you own the copyright to the photo.",
      category: SnippetCategory.social,
      isPinned: false,
      copyCount: 0,
      createdAt: now,
      updatedAt: now,
    ),
    Snippet(
      id: 'ex-image-stock',
      title: '[NEEDS PERMISSION] Watermarked Stock Image',
      content:
          'Type: Image | Status: NEEDS PERMISSION\nRemoving a watermark or grabbing a paid stock photo from search results for a brochure. Buy a license or choose a verified CC0/CC BY image.',
      category: SnippetCategory.social,
      isPinned: false,
      copyCount: 0,
      createdAt: now,
      updatedAt: now,
    ),
    Snippet(
      id: 'ex-ai-outline',
      title: '[CHECK LICENSE] AI-Drafted Study Outline',
      content:
          "Type: AI Draft | Status: CHECK LICENSE\nUsing an AI tool to brainstorm an outline and rewriting it in your own words. Always review the AI tool's terms and your college's AI disclosure rules.",
      category: SnippetCategory.prompts,
      isPinned: false,
      copyCount: 0,
      createdAt: now,
      updatedAt: now,
    ),
    Snippet(
      id: 'ex-ai-style',
      title: '[NEEDS PERMISSION] AI Copy of Living Artist',
      content:
          'Type: AI Draft | Status: NEEDS PERMISSION\nGenerating an image designed to mimic a copyrighted poster or trademarked mascot for a public event. Use original concepts or ask permission.',
      category: SnippetCategory.prompts,
      isPinned: false,
      copyCount: 0,
      createdAt: now,
      updatedAt: now,
    ),
  ];
}
