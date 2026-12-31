import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

const Map<String, String> kLegalGlossary = {
  'copyright':
      'A legal right that gives the creator of an original work control over copying, sharing, and adapting it.',
  'originality':
      'Created independently by you with a minimum spark of creativity — not copied word-for-word from someone else.',
  'fixation':
      'Saving or recording your idea in a lasting form, like a notebook, slide deck, image, video, or code file.',
  'exclusive rights':
      "The creator's sole control over who can copy, distribute, display, perform, or adapt their original work.",
  'moral rights':
      'Personal rights that protect being credited as the author (attribution) and preventing harmful edits (integrity).',
  'attribution':
      'Giving clear credit to the original creator, title, source link, and license when you reuse or quote their work.',
  'fair use':
      'A limited exception allowing brief quoting or use for study, criticism, research, or news without harming the original market.',
  'public domain':
      'Works with no active copyright restriction — anyone can freely copy, modify, and share them.',
  'creative commons':
      'Standardized free licenses (like CC0 and CC BY) that tell others exactly how they may reuse a work.',
  'sharealike':
      'A license rule (SA) requiring any remix or adapted version to be shared under the same license.',
  'noderivatives':
      'A license rule (ND) meaning you can share the original as-is, but you cannot edit, crop, or remix it.',
  'noncommercial':
      'A license rule (NC) allowing reuse only for non-commercial purposes such as personal or classroom projects.',
  'plagiarism':
      "Presenting someone else's words, code, or ideas as your own without proper credit or citation.",
  'license':
      'A written permission notice (such as MIT or CC BY) explaining how others are allowed to use a work.',
  'cc0':
      'Creative Commons Zero — the creator waives copyright so anyone can use, edit, and share the work freely.',
  'cc by':
      'Creative Commons Attribution — free to use, edit, and share even commercially, as long as you give proper credit.',
};

void showGlossaryDefinition(BuildContext context, String term, String definition) {
  showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(term),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(definition),
          const SizedBox(height: 12),
          Text(
            'Educational use only, not legal advice.',
            style: Theme.of(dialogContext).textTheme.bodySmall?.copyWith(
                  color: Theme.of(dialogContext).colorScheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
      actions: [
        FilledButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: const Text('Got it'),
        ),
      ],
    ),
  );
}

class GlossaryText extends StatefulWidget {
  const GlossaryText({
    super.key,
    required this.text,
    this.style,
  });

  final String text;
  final TextStyle? style;

  @override
  State<GlossaryText> createState() => _GlossaryTextState();
}

class _GlossaryTextState extends State<GlossaryText> {
  final List<TapGestureRecognizer> _recognizers = [];

  static final RegExp _termPattern = RegExp(
    '\\b(${(kLegalGlossary.keys.toList()..sort((a, b) => b.length.compareTo(a.length))).map(RegExp.escape).join('|')})\\b',
    caseSensitive: false,
  );

  @override
  void dispose() {
    for (final recognizer in _recognizers) {
      recognizer.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    for (final recognizer in _recognizers) {
      recognizer.dispose();
    }
    _recognizers.clear();

    final colors = Theme.of(context).colorScheme;
    final baseStyle = widget.style ?? Theme.of(context).textTheme.bodyMedium;
    final spans = <InlineSpan>[];
    var cursor = 0;

    for (final match in _termPattern.allMatches(widget.text)) {
      if (match.start > cursor) {
        spans.add(TextSpan(text: widget.text.substring(cursor, match.start)));
      }
      final matched = match.group(0) ?? '';
      final key = matched.toLowerCase();
      final definition = kLegalGlossary[key];
      if (definition != null) {
        final recognizer = TapGestureRecognizer()
          ..onTap = () => showGlossaryDefinition(context, matched, definition);
        _recognizers.add(recognizer);
        spans.add(
          TextSpan(
            text: matched,
            recognizer: recognizer,
            style: baseStyle?.copyWith(
              color: colors.primary,
              fontWeight: FontWeight.w700,
              decoration: TextDecoration.underline,
              decorationColor: colors.primary.withAlpha(140),
            ),
          ),
        );
      } else {
        spans.add(TextSpan(text: matched));
      }
      cursor = match.end;
    }

    if (cursor < widget.text.length) {
      spans.add(TextSpan(text: widget.text.substring(cursor)));
    }

    return RichText(
      text: TextSpan(style: baseStyle, children: spans),
    );
  }
}
