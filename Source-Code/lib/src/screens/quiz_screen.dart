import 'package:material_ui/material_ui.dart';

import '../providers/copywise_controller.dart';
import '../services/learning_data.dart';
import '../widgets/empty_state.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key, required this.controller});

  final CopyWiseController controller;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final Map<String, int> _answers = {};
  bool _recordedRun = false;
  bool _reviewMissedOnly = false;
  String _typeFilter = 'All';

  List<QuizQuestion> get _allQuestions => widget.controller.quizQuestions;

  bool _isScenario(QuizQuestion q) =>
      q.question.toLowerCase().startsWith('scenario:');

  List<QuizQuestion> get _visibleQuestions {
    return _allQuestions.where((q) {
      if (_typeFilter == 'MCQ' && _isScenario(q)) return false;
      if (_typeFilter == 'Scenario' && !_isScenario(q)) return false;
      if (_reviewMissedOnly) {
        final selected = _answers[q.id];
        if (selected == null) return false;
        return selected != q.correctIndex;
      }
      return true;
    }).toList(growable: false);
  }

  int get _score {
    var total = 0;
    for (final q in _allQuestions) {
      if (_answers[q.id] == q.correctIndex) total++;
    }
    return total;
  }

  int get _missedCount {
    var missed = 0;
    for (final q in _allQuestions) {
      final selected = _answers[q.id];
      if (selected != null && selected != q.correctIndex) missed++;
    }
    return missed;
  }

  void _selectAnswer(String questionId, int optionIndex) {
    final question = _allQuestions.firstWhere((q) => q.id == questionId);
    final isFirstAttemptForQuestion = !_answers.containsKey(questionId);
    setState(() => _answers[questionId] = optionIndex);
    if (isFirstAttemptForQuestion && optionIndex != question.correctIndex) {
      widget.controller.recordMissedQuizQuestion(questionId);
    }
    if (!_recordedRun &&
        _answers.length == _allQuestions.length &&
        _allQuestions.isNotEmpty) {
      _recordedRun = true;
      widget.controller.recordQuizResult(_score);
    }
  }

  void _reset() {
    setState(() {
      _answers.clear();
      _recordedRun = false;
      _reviewMissedOnly = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final answeredCount = _answers.length;
    final visible = _visibleQuestions;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
      children: [
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.quiz_outlined, color: colors.primary, size: 28),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Score: $_score / ${_allQuestions.length}',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          Text(
                            '$answeredCount answered • Best: ${widget.controller.bestQuizScore}/${_allQuestions.length} • Missed: $_missedCount',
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
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final type in const ['All', 'MCQ', 'Scenario'])
                      ChoiceChip(
                        label: Text(type),
                        selected: _typeFilter == type,
                        onSelected: (_) => setState(() => _typeFilter = type),
                      ),
                    FilterChip(
                      selected: _reviewMissedOnly,
                      avatar: Icon(
                        Icons.replay_circle_filled_outlined,
                        size: 16,
                        color: _reviewMissedOnly ? colors.error : null,
                      ),
                      label: Text('Review missed ($_missedCount)'),
                      onSelected: (value) =>
                          setState(() => _reviewMissedOnly = value),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        if (visible.isEmpty)
          const EmptyState(
            icon: Icons.check_circle_outline,
            title: 'No missed questions',
            subtitle: 'Answer questions or turn off Review missed to practice all items.',
          )
        else
          for (var i = 0; i < visible.length; i++) ...[
            _QuestionCard(
              index: _allQuestions.indexOf(visible[i]),
              question: visible[i],
              isScenario: _isScenario(visible[i]),
              selectedIndex: _answers[visible[i].id],
              onSelect: (optionIndex) =>
                  _selectAnswer(visible[i].id, optionIndex),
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
    required this.isScenario,
    required this.selectedIndex,
    required this.onSelect,
  });

  final int index;
  final QuizQuestion question;
  final bool isScenario;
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
            Row(
              children: [
                Text(
                  'Question ${index + 1}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: isScenario
                        ? colors.tertiaryContainer
                        : colors.secondaryContainer,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    isScenario ? 'SCENARIO' : 'MCQ',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      color: isScenario
                          ? colors.onTertiaryContainer
                          : colors.onSecondaryContainer,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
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
