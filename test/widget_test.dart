import 'package:cricket_score/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    dotenv.testLoad(fileInput: 'CRICKET_API_KEY=test');
  });

  testWidgets('app renders home screen title', (tester) async {
    await tester.pumpWidget(const CricketScoreApp());
    await tester.pump();

    expect(find.text('Cricket Score'), findsOneWidget);
    expect(find.text('Country'), findsOneWidget);
    expect(find.text('All'), findsOneWidget);
  });

  testWidgets('country dialog filters list by search query', (tester) async {
    await tester.pumpWidget(const CricketScoreApp());
    await tester.pump();

    await tester.tap(find.text('All'));
    await tester.pumpAndSettle();

    expect(find.text('Select country'), findsOneWidget);
    expect(find.text('India'), findsOneWidget);
    expect(find.text('Australia'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'india');
    await tester.pump();

    expect(find.text('India'), findsOneWidget);
    expect(find.text('Australia'), findsNothing);
  });
}