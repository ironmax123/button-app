import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:button_app/app.dart';

void main() {
  testWidgets('Home screen shows robot question', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: MyApp()));

    expect(find.text('ロボットですか？'), findsOneWidget);
    expect(find.text('はい'), findsOneWidget);
    expect(find.text('いいえ'), findsOneWidget);
  });
}
