import 'package:flutter/material.dart';
import '../data/refund_data.dart';
import '../providers/app_state.dart';
import '../widgets/common_widgets.dart';
import 'topic_detail_screen.dart';

/// Displays locally saved topic completion and quiz performance.
class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key, required this.appState});

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    final totalTopics = kRefundTopics.length;
    final completedCount = appState.completedTopicIds.length;
    final progress = totalTopics == 0 ? 0.0 : completedCount / totalTopics;
    final pct = (progress * 100).round();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Overall Learning Progress ($pct%)',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(value: progress, minHeight: 10),
                const SizedBox(height: 8),
                Text('$completedCount of $totalTopics refund topics completed'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: StatCard(
                icon: Icons.quiz_outlined,
                label: 'Best Quiz Score',
                value: '${appState.quizBestScore} / ${kQuizQuestions.length}',
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: StatCard(
                icon: Icons.history,
                label: 'Quiz Attempts',
                value: '${appState.quizAttempts}',
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        const SectionHeader(title: 'Topic Checklist'),
        const SizedBox(height: 8),
        ...kRefundTopics.map((topic) {
          final done = appState.completedTopicIds.contains(topic.id);
          return Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: Icon(
                done ? Icons.check_circle : Icons.radio_button_unchecked,
                color: done ? Colors.green : null,
              ),
              title: Text(topic.title),
              subtitle: Text(topic.category),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => TopicDetailScreen(
                    topic: topic,
                    appState: appState,
                  ),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
