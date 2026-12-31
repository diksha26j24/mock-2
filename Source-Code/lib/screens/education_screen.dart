import 'package:flutter/material.dart';
import '../data/refund_data.dart';
import '../providers/app_state.dart';
import 'topic_detail_screen.dart';

/// Refund Education screen with category filter chips and selectable topics.
class EducationScreen extends StatefulWidget {
  const EducationScreen({super.key, required this.appState});

  final AppState appState;

  @override
  State<EducationScreen> createState() => _EducationScreenState();
}

class _EducationScreenState extends State<EducationScreen> {
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final categories = ['All', ...kRefundTopics.map((t) => t.category).toSet()];
    final filtered = _selectedCategory == 'All'
        ? kRefundTopics
        : kRefundTopics.where((t) => t.category == _selectedCategory).toList();

    return Column(
      children: [
        SizedBox(
          height: 52,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, i) {
              final cat = categories[i];
              return ChoiceChip(
                label: Text(cat),
                selected: _selectedCategory == cat,
                onSelected: (_) => setState(() => _selectedCategory = cat),
              );
            },
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: filtered.length,
            itemBuilder: (context, i) {
              final topic = filtered[i];
              final isDone = widget.appState.completedTopicIds.contains(topic.id);
              final isSaved = widget.appState.bookmarkedIds.contains(topic.id);
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: CircleAvatar(child: Icon(topic.icon)),
                  title: Text(
                    topic.title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    topic.summary,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isDone)
                        const Icon(Icons.check_circle, color: Colors.green, size: 20),
                      IconButton(
                        icon: Icon(isSaved ? Icons.bookmark : Icons.bookmark_border),
                        onPressed: () => widget.appState.toggleBookmark(topic.id),
                      ),
                    ],
                  ),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => TopicDetailScreen(
                        topic: topic,
                        appState: widget.appState,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
