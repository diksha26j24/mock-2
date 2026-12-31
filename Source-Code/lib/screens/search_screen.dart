import 'package:flutter/material.dart';
import '../data/refund_data.dart';
import '../models/refund_topic.dart';
import '../providers/app_state.dart';
import 'topic_detail_screen.dart';

/// Offline case-insensitive keyword search across all refund topics.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, required this.appState});

  final AppState appState;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<RefundTopic> get _results {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return kRefundTopics;
    return kRefundTopics.where((t) {
      return t.title.toLowerCase().contains(q) ||
          t.category.toLowerCase().contains(q) ||
          t.summary.toLowerCase().contains(q) ||
          t.example.toLowerCase().contains(q) ||
          t.keyRights.any((r) => r.toLowerCase().contains(q)) ||
          t.steps.any((s) => s.toLowerCase().contains(q));
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: _controller,
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(
              hintText: 'Search refund rights, UPI, flights, warranty...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      tooltip: 'Clear search',
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _controller.clear();
                        setState(() => _query = '');
                      },
                    )
                  : null,
            ),
          ),
        ),
        Expanded(
          child: results.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      'No refund topics matched "$_query".\nTry keywords like "UPI", "flight", "return", or "warranty".',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: results.length,
                  itemBuilder: (context, i) {
                    final topic = results[i];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile(
                        leading: CircleAvatar(child: Icon(topic.icon)),
                        title: Text(
                          topic.title,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(topic.category),
                        trailing: const Icon(Icons.chevron_right),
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
