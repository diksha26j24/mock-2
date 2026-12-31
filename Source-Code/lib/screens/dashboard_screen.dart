import 'package:flutter/material.dart';
import '../data/refund_data.dart';
import '../providers/app_state.dart';
import '../widgets/common_widgets.dart';
import 'topic_detail_screen.dart';

/// Home dashboard with welcome banner, learning summaries, and quick navigation.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.appState,
    required this.onNavigateTab,
  });

  final AppState appState;
  final ValueChanged<int> onNavigateTab;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: scheme.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome, ${appState.userName}',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: scheme.onPrimaryContainer,
                      ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Learn your consumer refund rights, timelines, and dispute steps—100% offline.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: scheme.onPrimaryContainer,
                      ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const SectionHeader(title: 'Your Summary'),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: StatCard(
                icon: Icons.check_circle_outline,
                label: 'Topics Read',
                value: '${appState.completedTopicIds.length}',
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: StatCard(
                icon: Icons.quiz_outlined,
                label: 'Best Quiz',
                value: '${appState.quizBestScore}',
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: StatCard(
                icon: Icons.bookmarks_outlined,
                label: 'Bookmarks',
                value: '${appState.bookmarkedIds.length}',
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        const SectionHeader(title: 'Explore Refundia'),
        const SizedBox(height: 8),
        _FeatureTile(
          icon: Icons.menu_book_rounded,
          title: 'Refund Education',
          subtitle: 'Plain-language guides for e-commerce, travel, UPI & more.',
          onTap: () => onNavigateTab(1),
        ),
        _FeatureTile(
          icon: Icons.search_rounded,
          title: 'Search Topics',
          subtitle: 'Find answers by keyword, category, or refund scenario.',
          onTap: () => onNavigateTab(2),
        ),
        _FeatureTile(
          icon: Icons.quiz_rounded,
          title: 'Knowledge Quiz',
          subtitle: 'Test your understanding and save your best score.',
          onTap: () => onNavigateTab(3),
        ),
        _FeatureTile(
          icon: Icons.insights_rounded,
          title: 'Learning Progress',
          subtitle: 'Track completed modules and quiz attempts.',
          onTap: () => onNavigateTab(4),
        ),
        const SizedBox(height: 16),
        const SectionHeader(title: 'Quick Refund References (Offline)'),
        const SizedBox(height: 8),
        ...kRefundTopics.take(3).map(
          (topic) => Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: Icon(topic.icon, color: scheme.primary),
              title: Text(
                topic.title,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                topic.keyRights.first,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: const Icon(Icons.open_in_new, size: 18),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => TopicDetailScreen(
                    topic: topic,
                    appState: appState,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(child: Icon(icon)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
