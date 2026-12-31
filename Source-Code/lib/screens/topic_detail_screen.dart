import 'package:flutter/material.dart';
import '../data/refund_data.dart';
import '../models/refund_topic.dart';
import '../providers/app_state.dart';

/// Detailed view of a refund awareness topic with bookmark & completion actions.
class TopicDetailScreen extends StatelessWidget {
  const TopicDetailScreen({
    super.key,
    required this.topic,
    required this.appState,
  });

  final RefundTopic topic;
  final AppState appState;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final isBookmarked = appState.bookmarkedIds.contains(topic.id);
        final isCompleted = appState.completedTopicIds.contains(topic.id);
        final scheme = Theme.of(context).colorScheme;

        return Scaffold(
          appBar: AppBar(
            title: Text(topic.category),
            actions: [
              IconButton(
                tooltip: isBookmarked ? 'Remove bookmark' : 'Bookmark topic',
                icon: Icon(isBookmarked ? Icons.bookmark : Icons.bookmark_border),
                onPressed: () => appState.toggleBookmark(topic.id),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: scheme.primaryContainer,
                    child: Icon(topic.icon, color: scheme.onPrimaryContainer),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      topic.title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(topic.summary, style: Theme.of(context).textTheme.bodyLarge),
              const SizedBox(height: 18),
              _BulletSection(title: 'Key Consumer Rights', items: topic.keyRights),
              const SizedBox(height: 16),
              _BulletSection(title: 'Step-by-Step Action', items: topic.steps),
              const SizedBox(height: 16),
              Card(
                color: scheme.secondaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Real-World Example',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: scheme.onSecondaryContainer,
                            ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        topic.example,
                        style: TextStyle(color: scheme.onSecondaryContainer),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: isCompleted
                    ? null
                    : () async {
                        await appState.markTopicCompleted(topic.id);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Topic marked as completed!')),
                          );
                        }
                      },
                icon: Icon(isCompleted ? Icons.check_circle : Icons.check),
                label: Text(isCompleted ? 'Completed' : 'Mark as Completed'),
              ),
              const SizedBox(height: 10),
              Builder(
                builder: (context) {
                  final idx = kRefundTopics.indexWhere((t) => t.id == topic.id);
                  if (idx < 0 || idx >= kRefundTopics.length - 1) {
                    return const SizedBox.shrink();
                  }
                  final nextTopic = kRefundTopics[idx + 1];
                  return OutlinedButton.icon(
                    onPressed: () => Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (_) => TopicDetailScreen(
                          topic: nextTopic,
                          appState: appState,
                        ),
                      ),
                    ),
                    icon: const Icon(Icons.arrow_forward),
                    label: Text('Next: ${nextTopic.title}'),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class _BulletSection extends StatelessWidget {
  const _BulletSection({required this.title, required this.items});

  final String title;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 8),
        ...items.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('•  ', style: TextStyle(fontWeight: FontWeight.bold)),
                Expanded(child: Text(item)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
