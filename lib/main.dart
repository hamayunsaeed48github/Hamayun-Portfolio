import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:go_router/go_router.dart';
import 'theme/app_theme.dart';
import 'widgets/nav_bar.dart';
import 'widgets/hero_section.dart';
import 'widgets/about_section.dart';
import 'widgets/services_section.dart';
import 'widgets/products_showcase_section.dart';
import 'widgets/skills_section.dart';
import 'widgets/ai_section.dart';
import 'widgets/publishing_section.dart';
import 'widgets/projects_section.dart';
import 'widgets/experience_section.dart';
import 'widgets/contact_section.dart';
import 'widgets/footer_section.dart';
import 'widgets/app_pages.dart';
import 'widgets/js_proposal_ai/js_proposal_landing_page.dart';
import 'widgets/js_proposal_ai/js_proposal_privacy_page.dart';
import 'widgets/js_proposal_ai/js_proposal_terms_page.dart';
import 'widgets/js_proposal_ai/js_proposal_delete_account_page.dart';
import 'widgets/js_proposal_ai/js_proposal_contact_page.dart';
import 'data/portfolio_data.dart';

// GoRouter Router Configuration
final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  errorBuilder: (context, state) => const NotFoundPage(),
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const PortfolioHome(scrollToContact: false),
    ),
    GoRoute(
      path: '/contact',
      builder: (context, state) => const PortfolioHome(scrollToContact: true),
    ),
    GoRoute(
      path: '/apps/js-proposal-ai',
      builder: (context, state) => const JsProposalLandingPage(),
    ),
    GoRoute(
      path: '/apps/js-proposal-ai/privacy',
      builder: (context, state) => const JsProposalPrivacyPage(),
    ),
    GoRoute(
      path: '/apps/js-proposal-ai/terms',
      builder: (context, state) => const JsProposalTermsPage(),
    ),
    GoRoute(
      path: '/apps/js-proposal-ai/delete-account',
      builder: (context, state) => const JsProposalDeleteAccountPage(),
    ),
    GoRoute(
      path: '/apps/js-proposal-ai/contact',
      builder: (context, state) => const JsProposalContactPage(),
    ),
  ],
);

void main() {
  usePathUrlStrategy();
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext ctx) => MaterialApp.router(
    title: '${PortfolioData.name} — Portfolio',
    debugShowCheckedModeBanner: false,
    scrollBehavior: _WebScrollBehavior(),
    routerConfig: appRouter,
    theme: ThemeData.dark().copyWith(
      scaffoldBackgroundColor: AppColors.ink,
      primaryColor: AppColors.sand,
      textSelectionTheme: const TextSelectionThemeData(cursorColor: AppColors.sand),
    ),
  );
}

// Enable mouse-drag scrolling on web
class _WebScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    PointerDeviceKind.trackpad,
  };
}

// ── Home shell ────────────────────────────────────────────────────────────────
class PortfolioHome extends StatefulWidget {
  final bool scrollToContact;
  const PortfolioHome({super.key, this.scrollToContact = false});

  @override
  State<PortfolioHome> createState() => _HomeState();
}

class _HomeState extends State<PortfolioHome> {
  static const _labels = ['About', 'Services', 'Products', 'Skills', 'Projects', 'Experience', 'Publishing', 'Contact'];
  final List<GlobalKey> _keys = List.generate(8, (index) => GlobalKey());
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    if (widget.scrollToContact) {
      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
        _scrollTo(7);
      });
    }
  }

  void _scrollTo(int i) {
    final ctx = _keys[i].currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void _mobileMenu(BuildContext ctx) => showModalBottomSheet(
    context: ctx,
    backgroundColor: AppColors.surfaceCard,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
    builder: (sheetCtx) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 36,
          height: 4,
          margin: const EdgeInsets.only(top: 12),
          decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2)),
        ),
        const SizedBox(height: 8),
        ...List.generate(
          _labels.length,
          (i) => ListTile(
            leading: const Icon(Icons.arrow_forward_ios_rounded, size: 12, color: AppColors.teal),
            title: Text(_labels[i], style: AppText.bodyStrong),
            onTap: () {
              Navigator.pop(sheetCtx);
              Future.delayed(const Duration(milliseconds: 200), () => _scrollTo(i));
            },
          ),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext ctx) {
    final isMobile = MediaQuery.of(ctx).size.width < kBreakpoint;
    return Title(
      title: '${PortfolioData.name} — Senior Flutter & Mobile App Architect',
      color: AppColors.sand,
      child: Scaffold(
        backgroundColor: AppColors.ink,
        appBar: PortfolioNavBar(
          sectionLabels: _labels,
          onTapSection: _scrollTo,
          isMobile: isMobile,
          onMenuTap: () => _mobileMenu(ctx),
        ),
        body: SingleChildScrollView(
          controller: _scroll,
          child: Column(
            children: [
              HeroSection(isMobile: isMobile, onViewWork: () => _scrollTo(4), onContact: () => _scrollTo(7)),
              KeyedSubtree(key: _keys[0], child: AboutSection(isMobile: isMobile)),
              KeyedSubtree(key: _keys[1], child: ServicesSection(isMobile: isMobile)),
              KeyedSubtree(key: _keys[2], child: ProductsShowcaseSection(isMobile: isMobile)),
              KeyedSubtree(key: _keys[3], child: SkillsSection(isMobile: isMobile)),
              AISection(isMobile: isMobile),
              KeyedSubtree(key: _keys[4], child: ProjectsSection(isMobile: isMobile)),
              KeyedSubtree(key: _keys[5], child: ExperienceSection(isMobile: isMobile)),
              KeyedSubtree(key: _keys[6], child: PublishingSection(isMobile: isMobile)),
              KeyedSubtree(key: _keys[7], child: ContactSection(isMobile: isMobile)),
              FooterSection(isMobile: isMobile),
            ],
          ),
        ),
      ),
    );
  }
}
