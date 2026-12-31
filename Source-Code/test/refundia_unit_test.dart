import 'package:flutter_test/flutter_test.dart';
import 'package:refundia/data/refund_data.dart';
import 'package:refundia/providers/app_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('Offline search matches case-insensitively and handles no-match', () {
    final upiMatches = kRefundTopics
        .where((t) =>
            t.title.toLowerCase().contains('upi') ||
            t.summary.toLowerCase().contains('upi'))
        .toList();
    expect(upiMatches, isNotEmpty);

    final none = kRefundTopics
        .where((t) => t.title.toLowerCase().contains('zzzz_nonexistent'))
        .toList();
    expect(none, isEmpty);
  });

  test('Quiz scoring tracks best score and attempts', () async {
    final state = AppState();
    await state.load();

    await state.recordQuizScore(3);
    expect(state.quizBestScore, 3);
    expect(state.quizAttempts, 1);

    await state.recordQuizScore(2);
    expect(state.quizBestScore, 3);
    expect(state.quizAttempts, 2);

    await state.recordQuizScore(5);
    expect(state.quizBestScore, 5);
    expect(state.quizAttempts, 3);
  });

  test('Bookmarks and progress toggle and reset cleanly', () async {
    final state = AppState();
    await state.load();

    await state.toggleBookmark('ecom_return');
    expect(state.bookmarkedIds.contains('ecom_return'), isTrue);
    await state.toggleBookmark('ecom_return');
    expect(state.bookmarkedIds.contains('ecom_return'), isFalse);

    await state.markTopicCompleted('travel_flight');
    expect(state.completedTopicIds.contains('travel_flight'), isTrue);

    await state.resetProgress();
    expect(state.bookmarkedIds, isEmpty);
    expect(state.completedTopicIds, isEmpty);
    expect(state.quizBestScore, 0);
    expect(state.quizAttempts, 0);
  });
}
