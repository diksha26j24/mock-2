import 'package:flutter/material.dart';
import '../providers/app_state.dart';
import 'bookmarks_screen.dart';
import 'dashboard_screen.dart';
import 'education_screen.dart';
import 'profile_screen.dart';
import 'progress_screen.dart';
import 'quiz_screen.dart';
import 'search_screen.dart';

/// Main 5-tab navigation shell for Refundia.
class MainShell extends StatefulWidget {
  const MainShell({super.key, required this.appState});

  final AppState appState;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  static const _titles = [
    'Refundia',
    'Refund Education',
    'Search Topics',
    'Knowledge Quiz',
    'Learning Progress',
  ];

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _index == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _index != 0) {
          setState(() => _index = 0);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(_titles[_index]),
          actions: [
            IconButton(
              tooltip: 'Bookmarks',
              icon: const Icon(Icons.bookmarks_outlined),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => BookmarksScreen(appState: widget.appState),
                  ),
                );
              },
            ),
            IconButton(
              tooltip: 'Profile & Settings',
              icon: const Icon(Icons.person_outline),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ProfileScreen(appState: widget.appState),
                  ),
                );
              },
            ),
            IconButton(
              tooltip: 'Logout',
              icon: const Icon(Icons.logout),
              onPressed: () => widget.appState.logout(),
            ),
          ],
        ),
        body: switch (_index) {
          0 => DashboardScreen(
              appState: widget.appState,
              onNavigateTab: (i) => setState(() => _index = i),
            ),
          1 => EducationScreen(appState: widget.appState),
          2 => SearchScreen(appState: widget.appState),
          3 => QuizScreen(
              appState: widget.appState,
              onNavigateDashboard: () => setState(() => _index = 0),
            ),
          4 => ProgressScreen(appState: widget.appState),
          _ => Center(
              child: Text(
                '${_titles[_index]} (Tab ${_index + 1})',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
        },
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard), label: 'Dashboard'),
            NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'Learn'),
            NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
            NavigationDestination(icon: Icon(Icons.quiz_outlined), selectedIcon: Icon(Icons.quiz), label: 'Quiz'),
            NavigationDestination(icon: Icon(Icons.insights_outlined), selectedIcon: Icon(Icons.insights), label: 'Progress'),
          ],
        ),
      ),
    );
  }
}
