import 'package:flutter_test/flutter_test.dart';
import 'package:ndiwe/main.dart';

void main() {
  testWidgets('Ndiwe renders 4 V1 tabs and navigates cleanly', (tester) async {
    await tester.pumpWidget(const NdiweApp());

    expect(find.text('Ndiwe'), findsOneWidget);
    expect(find.text('Discover'), findsOneWidget);
    expect(find.text('Matches'), findsOneWidget);
    expect(find.text('Chats'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);

    await tester.tap(find.text('Chats'));
    await tester.pumpAndSettle();
    expect(find.text('Ndiwe Intro • Safe Space'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('EcoCash Premium'), findsOneWidget);
  });
}
