import 'package:cricket_score/app.dart';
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
    expect(find.text('India'), findsOneWidget);
  });
}