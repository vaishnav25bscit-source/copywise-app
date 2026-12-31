import 'package:material_ui/material_ui.dart';

enum SnippetCategory {
  general('General', Icons.notes_outlined, Color(0xFF4F46E5)),
  email('Email', Icons.mail_outline, Color(0xFF0EA5E9)),
  code('Code', Icons.code_rounded, Color(0xFF10B981)),
  social('Social', Icons.forum_outlined, Color(0xFFF59E0B)),
  address('Address', Icons.location_on_outlined, Color(0xFFEF4444)),
  prompts('Prompts', Icons.auto_awesome_outlined, Color(0xFF8B5CF6));

  const SnippetCategory(this.label, this.icon, this.accent);

  final String label;
  final IconData icon;
  final Color accent;

  static SnippetCategory fromName(String? value) {
    for (final item in SnippetCategory.values) {
      if (item.name == value) return item;
    }
    return SnippetCategory.general;
  }
}
