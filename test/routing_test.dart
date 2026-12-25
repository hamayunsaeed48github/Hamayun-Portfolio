import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/main.dart';
import 'package:portfolio/widgets/app_pages.dart';
import 'package:portfolio/widgets/js_proposal_ai/js_proposal_contact_page.dart';
import 'package:portfolio/widgets/js_proposal_ai/js_proposal_delete_account_page.dart';
import 'package:portfolio/widgets/js_proposal_ai/js_proposal_landing_page.dart';
import 'package:portfolio/widgets/js_proposal_ai/js_proposal_privacy_page.dart';
import 'package:portfolio/widgets/js_proposal_ai/js_proposal_terms_page.dart';
import 'package:visibility_detector/visibility_detector.dart';

void main() {
  setUpAll(() {
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
  });

  testWidgets('Route / renders PortfolioHome', (WidgetTester tester) async {
    appRouter.go('/');
    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(seconds: 1));

    expect(find.byType(PortfolioHome), findsOneWidget);
    expect(find.byType(JsProposalLandingPage), findsNothing);
    expect(find.byType(JsProposalTermsPage), findsNothing);
  });

  testWidgets('Route /contact renders PortfolioHome with scroll', (WidgetTester tester) async {
    appRouter.go('/contact');
    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(seconds: 1));

    expect(find.byType(PortfolioHome), findsOneWidget);
  });

  testWidgets('Route /apps/js-proposal-ai renders JsProposalLandingPage', (WidgetTester tester) async {
    appRouter.go('/apps/js-proposal-ai');
    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(seconds: 1));

    expect(find.byType(JsProposalLandingPage), findsOneWidget);
    expect(find.byType(PortfolioHome), findsNothing);
  });

  testWidgets('Route /apps/js-proposal-ai/privacy renders JsProposalPrivacyPage', (WidgetTester tester) async {
    appRouter.go('/apps/js-proposal-ai/privacy');
    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(seconds: 1));

    expect(find.byType(JsProposalPrivacyPage), findsOneWidget);
    expect(find.byType(PortfolioHome), findsNothing);
  });

  testWidgets('Route /apps/js-proposal-ai/terms renders JsProposalTermsPage', (WidgetTester tester) async {
    appRouter.go('/apps/js-proposal-ai/terms');
    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(seconds: 1));

    expect(find.byType(JsProposalTermsPage), findsOneWidget);
    expect(find.byType(PortfolioHome), findsNothing);
  });

  testWidgets('Route /apps/js-proposal-ai/delete-account renders JsProposalDeleteAccountPage', (WidgetTester tester) async {
    appRouter.go('/apps/js-proposal-ai/delete-account');
    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(seconds: 1));

    expect(find.byType(JsProposalDeleteAccountPage), findsOneWidget);
    expect(find.byType(PortfolioHome), findsNothing);
  });

  testWidgets('Route /apps/js-proposal-ai/contact renders JsProposalContactPage', (WidgetTester tester) async {
    appRouter.go('/apps/js-proposal-ai/contact');
    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(seconds: 1));

    expect(find.byType(JsProposalContactPage), findsOneWidget);
    expect(find.byType(PortfolioHome), findsNothing);
  });

  testWidgets('Unknown route renders NotFoundPage (404)', (WidgetTester tester) async {
    appRouter.go('/random-non-existent-route');
    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(seconds: 1));

    expect(find.byType(NotFoundPage), findsOneWidget);
    expect(find.byType(PortfolioHome), findsNothing);
  });
}
