import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/main.dart';
import 'package:visibility_detector/visibility_detector.dart';

void main() {
  testWidgets('Portfolio app smoke test', (WidgetTester tester) async {
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(PortfolioApp), findsOneWidget);
  });
}
