import 'package:flutter/material.dart';
import '../data/refund_data.dart';
import '../providers/app_state.dart';

/// Offline multiple-choice quiz with instant feedback, score calculation, and retry.
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key, required this.appState});

  final AppState appState;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentIndex = 0;
  int? _selectedOption;
  int _score = 0;
  bool _finished = false;

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = index;
      if (index == kQuizQuestions[_currentIndex].correctIndex) {
        _score += 1;
      }
    });
  }

  Future<void> _next() async {
    if (_currentIndex < kQuizQuestions.length - 1) {
      setState(() {
        _currentIndex += 1;
        _selectedOption = null;
      });
    } else {
      await widget.appState.recordQuizScore(_score);
      if (mounted) {
        setState(() => _finished = true);
      }
    }
  }

  void _restart() {
    setState(() {
      _currentIndex = 0;
      _selectedOption = null;
      _score = 0;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    if (_finished) {
      final total = kQuizQuestions.length;
      final pct = ((_score / total) * 100).round();
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.emoji_events_rounded, size: 72, color: scheme.primary),
              const SizedBox(height: 16),
              Text(
                'Quiz Complete!',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                'You scored $_score out of $total ($pct%)',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 6),
              Text(
                'Best Score: ${widget.appState.quizBestScore} / $total',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: _restart,
                icon: const Icon(Icons.replay),
                label: const Text('Retake Quiz'),
              ),
            ],
          ),
        ),
      );
    }

    final q = kQuizQuestions[_currentIndex];
    final total = kQuizQuestions.length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Question ${_currentIndex + 1} of $total',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(value: (_currentIndex + 1) / total),
        const SizedBox(height: 20),
        Text(
          q.question,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 16),
        ...List.generate(q.options.length, (i) {
          final isSelected = _selectedOption == i;
          final isCorrect = i == q.correctIndex;
          Color? tileColor;
          if (_selectedOption != null) {
            if (isCorrect) {
              tileColor = Colors.green.withValues(alpha: 0.15);
            } else if (isSelected) {
              tileColor = scheme.errorContainer;
            }
          }
          return Card(
            color: tileColor,
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              title: Text(q.options[i]),
              trailing: _selectedOption == null
                  ? null
                  : Icon(
                      isCorrect
                          ? Icons.check_circle
                          : (isSelected ? Icons.cancel : null),
                      color: isCorrect ? Colors.green : scheme.error,
                    ),
              onTap: () => _selectOption(i),
            ),
          );
        }),
        if (_selectedOption != null) ...[
          const SizedBox(height: 8),
          Card(
            color: scheme.secondaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                q.explanation,
                style: TextStyle(color: scheme.onSecondaryContainer),
              ),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _next,
            child: Text(_currentIndex < total - 1 ? 'Next Question' : 'See Results'),
          ),
        ],
      ],
    );
  }
}
