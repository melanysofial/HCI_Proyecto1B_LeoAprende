// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:leo_mas_aprende_espanol/models/user_progress.dart';

void main() {
  test('UserProgressNotifier updates xp and level', () {
    final notifier = UserProgressNotifier();
    notifier.addXp(120);
    expect(notifier.state.xp, 120);
    expect(notifier.state.level, 2);
  });
}
