import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';
import '../fade_in_widget.dart';
import 'js_proposal_common_widgets.dart';

class JsProposalLandingPage extends StatefulWidget {
  const JsProposalLandingPage({super.key});

  @override
  State<JsProposalLandingPage> createState() => _JsProposalLandingPageState();
}

class _JsProposalLandingPageState extends State<JsProposalLandingPage> {
  final _scrollController = ScrollController();
  final _featuresKey = GlobalKey();
  final _howItWorksKey = GlobalKey();
  final _faqKey = GlobalKey();

  void _scrollToKey(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < kBreakpoint;

    return Title(
      title: 'JS Proposal AI — Create Professional Proposals & CVs with AI',
      color: AppColors.sand,
      child: Scaffold(
        backgroundColor: AppColors.ink,
        appBar: JsProposalHeader(
          onOverviewTap: () => _scrollController.animateTo(0, duration: const Duration(milliseconds: 500), curve: Curves.easeInOut),
          onFeaturesTap: () => _scrollToKey(_featuresKey),
          onHowItWorksTap: () => _scrollToKey(_howItWorksKey),
          onFaqTap: () => _scrollToKey(_faqKey),
        ),
        body: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: [
              // SECTION A: HERO
              _buildHeroSection(isMobile),

              // SECTION B & C & D: PRODUCT OVERVIEW & MODULES
              KeyedSubtree(
                key: _featuresKey,
                child: _buildModulesSection(isMobile),
              ),

              // SECTION E: HOW IT WORKS
              KeyedSubtree(
                key: _howItWorksKey,
                child: _buildHowItWorksSection(isMobile),
              ),

              // SECTION F: FEATURE SHOWCASE & APPS
              _buildFeatureShowcase(isMobile),

              // SECTION G: BENEFITS
              _buildBenefitsSection(isMobile),

              // SECTION H: FAQ
              KeyedSubtree(
                key: _faqKey,
                child: _buildFaqSection(isMobile),
              ),

              // SECTION I: FINAL CTA
              _buildFinalCtaSection(isMobile),

              // SECTION J: FOOTER
              JsProposalFooter(isMobile: isMobile),
            ],
          ),
        ),
      ),
    );
  }

  // ── SECTION A: HERO ────────────────────────────────────────────────────────
  Widget _buildHeroSection(bool isMobile) {
    return Container(
      width: double.infinity,
      color: AppColors.surface,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: isMobile ? 60 : 100,
      ),
      child: Column(
        children: [
          FadeInOnScroll(
            child: const JsProposalSectionBadge(
              text: '01 // PRODUCT LANDING PAGE',
              icon: Icons.auto_awesome,
            ),
          ),
          const SizedBox(height: 20),
          FadeInOnScroll(
            delay: const Duration(milliseconds: 100),
            child: Text(
              'Create Professional\nProposals & CVs with AI',
              textAlign: TextAlign.center,
              style: isMobile
                  ? AppText.display.copyWith(fontSize: 32, letterSpacing: -1.0)
                  : AppText.display.copyWith(fontSize: 54),
            ),
          ),
          const SizedBox(height: 20),
          FadeInOnScroll(
            delay: const Duration(milliseconds: 200),
            child: Container(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Text(
                'Your AI-powered assistant for creating professional freelance proposals and polished CVs. Save time, improve your presentation and focus on winning opportunities.',
                textAlign: TextAlign.center,
                style: AppText.body.copyWith(
                  fontSize: isMobile ? 15 : 18,
                  height: 1.6,
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
          FadeInOnScroll(
            delay: const Duration(milliseconds: 300),
            child: Wrap(
              spacing: 16,
              runSpacing: 14,
              alignment: WrapAlignment.center,
              children: [
                // Download Google Play CTA (Disabled with Coming Soon Badge)
                ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Google Play Store launch coming soon! Stay tuned.'),
                        backgroundColor: AppColors.tealDark,
                      ),
                    );
                  },
                  icon: const Icon(Icons.shop, size: 20),
                  label: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('GET IT ON', style: AppText.mono.copyWith(fontSize: 9, color: AppColors.ink)),
                      Text('Google Play (Coming Soon)', style: AppText.button.copyWith(fontSize: 14, color: AppColors.ink)),
                    ],
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.sand,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () => _scrollToKey(_featuresKey),
                  icon: const Icon(Icons.explore_outlined, size: 18),
                  label: const Text('Explore Features'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.paper,
                    side: const BorderSide(color: AppColors.border, width: 1.5),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    textStyle: AppText.button,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 48),
          FadeInOnScroll(
            delay: const Duration(milliseconds: 400),
            child: Container(
              constraints: const BoxConstraints(maxWidth: 800),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.surfaceCard,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 30,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.sand.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.verified_outlined, color: AppColors.sand, size: 24),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Designed for Freelancers & Job Seekers', style: AppText.h4),
                        const SizedBox(height: 4),
                        Text(
                          'Generate tailored client proposals for Upwork/Fiverr and export A4 formatted CV PDFs in seconds.',
                          style: AppText.small,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── SECTION B, C & D: PRODUCT OVERVIEW & MODULES ────────────────────────────
  Widget _buildModulesSection(bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: isMobile ? 60 : 100,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const JsProposalSectionBadge(
            text: '02 // DUAL AI ENGINES',
            icon: Icons.view_module_outlined,
          ),
          const SizedBox(height: 16),
          Text(
            'Two Core Modules built for Speed & Precision',
            style: isMobile ? AppText.h2.copyWith(fontSize: 26) : AppText.h2,
          ),
          const SizedBox(height: 12),
          Text(
            'JS Proposal AI combines proposal drafting and CV generation into a simple mobile workflow.',
            style: AppText.body,
          ),
          const SizedBox(height: 48),

          // MODULE 1: PROPOSAL GENERATOR
          Container(
            padding: EdgeInsets.all(isMobile ? 24 : 40),
            decoration: BoxDecoration(
              color: AppColors.surfaceCard,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.sand.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.description_outlined, color: AppColors.sand, size: 28),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('1. AI Proposal Generator', style: AppText.h3),
                          Text('Win More Freelance Clients on Upwork, Fiverr & LinkedIn', style: AppText.small),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text(
                  'Instantly generate compelling, custom proposal pitches tailored to client job descriptions.',
                  style: AppText.body,
                ),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 16,
                  runSpacing: 12,
                  children: [
                    _buildFeatureTag('Client Info Input'),
                    _buildFeatureTag('Project Title & Scope'),
                    _buildFeatureTag('Budget & Timeline Input'),
                    _buildFeatureTag('Tone Selection (Professional, Persuasive, Concise)'),
                    _buildFeatureTag('One-Tap Copy & Edit'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // MODULE 2: CV GENERATOR
          Container(
            padding: EdgeInsets.all(isMobile ? 24 : 40),
            decoration: BoxDecoration(
              color: AppColors.surfaceCard,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.tealDark.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.badge_outlined, color: AppColors.teal, size: 28),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('2. AI CV Generator', style: AppText.h3),
                          Text('Generate Professional A4 Formatted CV PDFs', style: AppText.small),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text(
                  'Create structured, job-ready CV documents. Input your experience, let AI refine your professional summary, and export a clean PDF.',
                  style: AppText.body,
                ),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 16,
                  runSpacing: 12,
                  children: [
                    _buildFeatureTag('Personal & Contact Info'),
                    _buildFeatureTag('AI Professional Summary'),
                    _buildFeatureTag('Work Experience & Projects'),
                    _buildFeatureTag('Skills & Education'),
                    _buildFeatureTag('Export as PDF Document'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureTag(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle_outline, size: 14, color: AppColors.sand),
          const SizedBox(width: 8),
          Flexible(
            child: Text(label, style: AppText.small.copyWith(color: AppColors.paper)),
          ),
        ],
      ),
    );
  }

  // ── SECTION E: HOW IT WORKS ────────────────────────────────────────────────
  Widget _buildHowItWorksSection(bool isMobile) {
    return Container(
      color: AppColors.surface,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: isMobile ? 60 : 100,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const JsProposalSectionBadge(
            text: '03 // SIMPLE WORKFLOW',
            icon: Icons.timeline,
          ),
          const SizedBox(height: 16),
          Text(
            '3 Steps to Your Perfect Proposal or CV',
            style: isMobile ? AppText.h2.copyWith(fontSize: 26) : AppText.h2,
          ),
          const SizedBox(height: 48),

          isMobile
              ? Column(
                  children: [
                    _buildStepCard('1', 'Enter Information', 'Provide job description, client name, or your career history.', Icons.edit_note),
                    const SizedBox(height: 20),
                    _buildStepCard('2', 'AI Content Generation', 'AI processes requirements and crafts structured proposals or CV copy.', Icons.auto_awesome),
                    const SizedBox(height: 20),
                    _buildStepCard('3', 'Copy or Export PDF', 'Copy proposal text or export your formatted CV PDF.', Icons.picture_as_pdf),
                  ],
                )
              : Row(
                  children: [
                    Expanded(child: _buildStepCard('1', 'Enter Information', 'Provide job description, client name, or career details.', Icons.edit_note)),
                    const SizedBox(width: 24),
                    Expanded(child: _buildStepCard('2', 'AI Generation', 'AI crafts structured proposals or professional CV text.', Icons.auto_awesome)),
                    const SizedBox(width: 24),
                    Expanded(child: _buildStepCard('3', 'Copy or Export PDF', 'Copy proposal text or export your formatted CV PDF.', Icons.picture_as_pdf)),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _buildStepCard(String number, String title, String desc, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  color: AppColors.sand,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(number, style: AppText.h4.copyWith(color: AppColors.ink)),
              ),
              Icon(icon, color: AppColors.sand, size: 24),
            ],
          ),
          const SizedBox(height: 20),
          Text(title, style: AppText.h3.copyWith(fontSize: 18)),
          const SizedBox(height: 10),
          Text(desc, style: AppText.body.copyWith(fontSize: 14)),
        ],
      ),
    );
  }

  // ── SECTION F: FEATURE SHOWCASE ───────────────────────────────────────────
  Widget _buildFeatureShowcase(bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: isMobile ? 60 : 100,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const JsProposalSectionBadge(
            text: '04 // INTERFACE SHOWCASE',
            icon: Icons.smartphone,
          ),
          const SizedBox(height: 16),
          Text('Clean Mobile User Experience', style: AppText.h2),
          const SizedBox(height: 12),
          Text('Built natively for Android and iOS using Flutter.', style: AppText.body),
          const SizedBox(height: 40),
          Wrap(
            spacing: 24,
            runSpacing: 24,
            children: [
              _buildShowcaseCard(
                title: 'Smart Tone Selector',
                desc: 'Switch between Professional, Persuasive, and Formal proposal tones.',
                icon: Icons.tune,
              ),
              _buildShowcaseCard(
                title: 'Instant PDF Renderer',
                desc: 'Generate clean A4 formatted document layouts on your device.',
                icon: Icons.picture_as_pdf_outlined,
              ),
              _buildShowcaseCard(
                title: 'Fast Copy & Share',
                desc: 'Copy proposals directly into Upwork, Fiverr, or Email with one tap.',
                icon: Icons.content_copy,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildShowcaseCard({required String title, required String desc, required IconData icon}) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.sand, size: 28),
          const SizedBox(height: 16),
          Text(title, style: AppText.h4),
          const SizedBox(height: 8),
          Text(desc, style: AppText.small),
        ],
      ),
    );
  }

  // ── SECTION G: BENEFITS ───────────────────────────────────────────────────
  Widget _buildBenefitsSection(bool isMobile) {
    return Container(
      color: AppColors.surface,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: isMobile ? 60 : 100,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const JsProposalSectionBadge(
            text: '05 // VALUE PROPOSITION',
            icon: Icons.stars,
          ),
          const SizedBox(height: 16),
          Text('Why Use JS Proposal AI?', style: AppText.h2),
          const SizedBox(height: 40),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            children: [
              _buildBenefitItem('Save Time', 'Draft high quality proposals in under 60 seconds.'),
              _buildBenefitItem('Win Clients', 'Stand out with tailored, persuasive pitch messaging.'),
              _buildBenefitItem('PDF Formatting', 'Clean A4 layout generation for resumes and CVs.'),
              _buildBenefitItem('Mobile Native', 'Fast, lightweight performance on Android and iOS.'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBenefitItem(String title, String desc) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: AppColors.sand, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppText.bodyStrong.copyWith(fontSize: 14)),
                Text(desc, style: AppText.small.copyWith(fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── SECTION H: FAQ ────────────────────────────────────────────────────────
  Widget _buildFaqSection(bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: isMobile ? 60 : 100,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const JsProposalSectionBadge(
            text: '06 // FREQUENTLY ASKED QUESTIONS',
            icon: Icons.help_outline,
          ),
          const SizedBox(height: 16),
          Text('Got Questions? We Have Answers', style: AppText.h2),
          const SizedBox(height: 40),
          const _FaqAccordion(
            question: 'What is JS Proposal AI?',
            answer: 'JS Proposal AI is a mobile application designed for freelancers and job seekers. It uses AI to generate tailored proposal pitches for freelance job postings and creates professional CV documents ready for PDF export.',
          ),
          const _FaqAccordion(
            question: 'Is JS Proposal AI free to use?',
            answer: 'Yes! Core features for generating proposals and drafting CVs are accessible to users.',
          ),
          const _FaqAccordion(
            question: 'Can I export my generated CV as a PDF file?',
            answer: 'Yes. The CV Generator module creates an A4 formatted document that can be exported directly as a PDF file to your mobile device storage.',
          ),
          const _FaqAccordion(
            question: 'How do I request account deletion?',
            answer: 'You can request account deletion at any time via the Account Deletion page (/apps/js-proposal-ai/delete-account) or by contacting support.',
          ),
          const _FaqAccordion(
            question: 'How can I contact customer support?',
            answer: 'You can send a message directly through the Customer Support Page (/apps/js-proposal-ai/contact) or email hamayunsaeed48@gmail.com.',
          ),
        ],
      ),
    );
  }

  // ── SECTION I: FINAL CTA ──────────────────────────────────────────────────
  Widget _buildFinalCtaSection(bool isMobile) {
    return Container(
      color: AppColors.surface,
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: isMobile ? 60 : 80,
      ),
      child: Column(
        children: [
          Text(
            'Start Creating Better Proposals Today',
            textAlign: TextAlign.center,
            style: isMobile ? AppText.h2.copyWith(fontSize: 26) : AppText.h2,
          ),
          const SizedBox(height: 16),
          Text(
            'Elevate your freelance pitches and career documents with AI assistance.',
            textAlign: TextAlign.center,
            style: AppText.body,
          ),
          const SizedBox(height: 32),
          Wrap(
            spacing: 16,
            runSpacing: 12,
            children: [
              ElevatedButton.icon(
                onPressed: () => context.go('/apps/js-proposal-ai/contact'),
                icon: const Icon(Icons.download_rounded),
                label: const Text('Get App / Contact Support'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.sand,
                  foregroundColor: AppColors.ink,
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
              OutlinedButton.icon(
                onPressed: () => context.go('/apps/js-proposal-ai/privacy'),
                icon: const Icon(Icons.privacy_tip_outlined),
                label: const Text('Privacy Policy'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.paper,
                  side: const BorderSide(color: AppColors.border),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FaqAccordion extends StatefulWidget {
  final String question, answer;

  const _FaqAccordion({required this.question, required this.answer});

  @override
  State<_FaqAccordion> createState() => _FaqAccordionState();
}

class _FaqAccordionState extends State<_FaqAccordion> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: AppColors.surfaceCard,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            children: [
              ListTile(
                title: Text(widget.question, style: AppText.bodyStrong.copyWith(fontSize: 15)),
                trailing: Icon(
                  _expanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                  color: AppColors.sand,
                ),
                onTap: () => setState(() => _expanded = !_expanded),
              ),
              if (_expanded)
                Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
                  child: Text(widget.answer, style: AppText.body.copyWith(fontSize: 14)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
