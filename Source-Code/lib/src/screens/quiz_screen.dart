import 'package:material_ui/material_ui.dart';

import '../providers/copywise_controller.dart';
import '../services/learning_data.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key, required this.controller});

  final CopyWiseController controller;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final Map<String, int> _answers = {};
  bool _recordedRun = false;

  List<QuizQuestion> get _questions => widget.controller.quizQuestions;

  int get _score {
    var total = 0;
    for (final q in _questions) {
      if (_answers[q.id] == q.correctIndex) total++;
    }
    return total;
  }

  void _selectAnswer(String questionId, int optionIndex) {
    final question = _questions.firstWhere((q) => q.id == questionId);
    final isFirstAttemptForQuestion = !_answers.containsKey(questionId);
    setState(() => _answers[questionId] = optionIndex);
    if (isFirstAttemptForQuestion && optionIndex != question.correctIndex) {
      widget.controller.recordMissedQuizQuestion(questionId);
    }
    if (!_recordedRun && _answers.length == _questions.length && _questions.isNotEmpty) {
      _recordedRun = true;
      widget.controller.recordQuizResult(_score);
    }
  }

  void _reset() {
    setState(() {
      _answers.clear();
      _recordedRun = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final answeredCount = _answers.length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
      children: [
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(Icons.quiz_outlined, color: colors.primary, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Score: $_score / ${_questions.length}',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        '$answeredCount answered • Best: ${widget.controller.bestQuizScore}/${_questions.length}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                ),
                if (answeredCount > 0)
                  TextButton.icon(
                    onPressed: _reset,
                    icon: const Icon(Icons.refresh, size: 18),
                    label: const Text('Reset'),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        for (var i = 0; i < _questions.length; i++) ...[
          _QuestionCard(
            index: i,
            question: _questions[i],
            selectedIndex: _answers[_questions[i].id],
            onSelect: (optionIndex) =>
                _selectAnswer(_questions[i].id, optionIndex),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}

class _QuestionCard extends StatelessWidget {
  const _QuestionCard({
    required this.index,
    required this.question,
    required this.selectedIndex,
    required this.onSelect,
  });

  final int index;
  final QuizQuestion question;
  final int? selectedIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final answered = selectedIndex != null;
    final isCorrect = selectedIndex == question.correctIndex;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Question ${index + 1}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              question.question,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            for (var i = 0; i < question.options.length; i++) ...[
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      side: BorderSide(
                        color: !answered
                            ? colors.outlineVariant
                            : i == question.correctIndex
                                ? const Color(0xFF10B981)
                                : i == selectedIndex
                                    ? colors.error
                                    : colors.outlineVariant,
                      ),
                      backgroundColor: !answered
                          ? null
                          : i == question.correctIndex
                              ? const Color(0xFF10B981).withAlpha(24)
                              : i == selectedIndex
                                  ? colors.error.withAlpha(24)
                                  : null,
                    ),
                    onPressed: () => onSelect(i),
                    child: Text(question.options[i]),
                  ),
                ),
              ),
            ],
            if (answered) ...[
              const SizedBox(height: 4),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    isCorrect ? Icons.check_circle_outline : Icons.info_outline,
                    size: 18,
                    color: isCorrect ? const Color(0xFF10B981) : colors.error,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      question.explanation,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
