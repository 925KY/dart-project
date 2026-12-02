import 'package:crackclock/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows the result while typing', (tester) async {
    await tester.pumpWidget(const CrackClockApp());
    expect(find.text('Waiting for a password'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'summer2024');
    await tester.pump();

    expect(find.text('Very weak'), findsOneWidget);
    expect(find.text('20.9 bits'), findsOneWidget);
  });
}
