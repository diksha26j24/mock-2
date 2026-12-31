import 'package:flutter/material.dart';
import '../data/refund_data.dart';
import '../providers/app_state.dart';
import 'topic_detail_screen.dart';

/// Displays locally saved bookmarked refund topics.
class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key, required this.appState});

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bookmarks')),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          final savedTopics = kRefundTopics
              .where((t) => appState.bookmarkedIds.contains(t.id))
              .toList();

          if (savedTopics.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'No bookmarks yet.\nTap the bookmark icon on any refund topic to save it here.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: savedTopics.length,
            itemBuilder: (context, i) {
              final topic = savedTopics[i];
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: CircleAvatar(child: Icon(topic.icon)),
                  title: Text(
                    topic.title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(topic.category),
                  trailing: IconButton(
                    tooltip: 'Remove bookmark',
                    icon: const Icon(Icons.bookmark_remove_outlined),
                    onPressed: () => appState.toggleBookmark(topic.id),
                  ),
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
            },
          );
        },
      ),
    );
  }
}
