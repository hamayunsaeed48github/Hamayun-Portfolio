import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import 'footer_section.dart';

/// Base layout container for application sub-routes
class _SubPageLayout extends StatelessWidget {
  final String pageTitle;
  final String badgeText;
  final String title;
  final String description;
  final Widget child;

  const _SubPageLayout({
    required this.pageTitle,
    required this.badgeText,
    required this.title,
    required this.description,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < kBreakpoint;

    return Title(
      title: '$pageTitle — Hamayun Saeed',
      color: AppColors.sand,
      child: Scaffold(
        backgroundColor: AppColors.ink,
        appBar: AppBar(
          backgroundColor: AppColors.surface,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_rounded, color: AppColors.sand),
            onPressed: () => context.go('/'),
            tooltip: 'Return to Portfolio Home',
          ),
          title: Row(
            children: [
              Text(
                'Hamayun Digital',
                style: AppText.h4.copyWith(fontSize: 16),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.surfaceLight,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: AppColors.border),
                ),
                child: Text(
                  'APPS',
                  style: AppText.mono.copyWith(fontSize: 9),
                ),
              ),
            ],
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: TextButton.icon(
                onPressed: () => context.go('/'),
                icon: const Icon(Icons.home_outlined, size: 18, color: AppColors.mistLight),
                label: Text(
                  'Home Portfolio',
                  style: AppText.bodyStrong.copyWith(fontSize: 13, color: AppColors.paper),
                ),
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 24 : 80,
                  vertical: isMobile ? 48 : 80,
                ),
                color: AppColors.surface,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      badgeText.toUpperCase(),
                      style: AppText.mono,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      title,
                      style: isMobile ? AppText.h2.copyWith(fontSize: 28) : AppText.h2,
                    ),
                    const SizedBox(height: 14),
                    Text(
                      description,
                      style: AppText.body,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 20 : 80,
                  vertical: isMobile ? 32 : 60,
                ),
                child: child,
              ),
              FooterSection(isMobile: isMobile),
            ],
          ),
        ),
      ),
    );
  }
}

/// Placeholder Product Page for JS Proposal AI
class JsProposalAiPage extends StatelessWidget {
  const JsProposalAiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _SubPageLayout(
      pageTitle: 'JS Proposal AI — Overview',
      badgeText: '01 // PRODUCT ECOSYSTEM',
      title: 'JS Proposal AI',
      description: 'AI-Powered Proposal & Professional CV Generator Application.',
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: AppColors.surfaceCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.sand.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.auto_awesome, color: AppColors.sand, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Product Page Foundation Ready', style: AppText.h3),
                      const SizedBox(height: 4),
                      Text(
                        'Route: /apps/js-proposal-ai',
                        style: AppText.mono.copyWith(color: AppColors.sand, fontSize: 11),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'Phase 1 routing foundation complete. The dedicated product page features, mobile app screenshots, and download links will be integrated here.',
              style: AppText.body,
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                OutlinedButton.icon(
                  onPressed: () => context.go('/apps/js-proposal-ai/privacy'),
                  icon: const Icon(Icons.privacy_tip_outlined, size: 18),
                  label: const Text('Privacy Policy'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.sand,
                    side: const BorderSide(color: AppColors.border),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () => context.go('/apps/js-proposal-ai/terms'),
                  icon: const Icon(Icons.gavel_outlined, size: 18),
                  label: const Text('Terms & Conditions'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.sand,
                    side: const BorderSide(color: AppColors.border),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () => context.go('/apps/js-proposal-ai/delete-account'),
                  icon: const Icon(Icons.delete_outline, size: 18),
                  label: const Text('Account Deletion'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.sand,
                    side: const BorderSide(color: AppColors.border),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Placeholder Privacy Policy Page
class JsProposalAiPrivacyPage extends StatelessWidget {
  const JsProposalAiPrivacyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _SubPageLayout(
      pageTitle: 'Privacy Policy — JS Proposal AI',
      badgeText: 'LEGAL & COMPLIANCE',
      title: 'Privacy Policy',
      description: 'Official Privacy Policy for JS Proposal AI Mobile Application.',
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: AppColors.surfaceCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('JS Proposal AI — Privacy Policy', style: AppText.h3),
            const SizedBox(height: 8),
            Text('Last Updated: October 2026', style: AppText.small),
            const SizedBox(height: 20),
            Text(
              'Your privacy is important to us. JS Proposal AI respects user privacy regarding any information collected across our application.',
              style: AppText.body,
            ),
            const SizedBox(height: 16),
            Text(
              '1. Data Collection & Usage\nWe only ask for personal information when we truly need it to provide a service to you. We collect it by fair and lawful means, with your knowledge and consent.\n\n2. Data Protection\nWe protect stored data within commercially acceptable means to prevent loss and theft, as well as unauthorized access, disclosure, copying, use, or modification.',
              style: AppText.body,
            ),
          ],
        ),
      ),
    );
  }
}

/// Placeholder Terms Page
class JsProposalAiTermsPage extends StatelessWidget {
  const JsProposalAiTermsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _SubPageLayout(
      pageTitle: 'Terms & Conditions — JS Proposal AI',
      badgeText: 'LEGAL & COMPLIANCE',
      title: 'Terms & Conditions',
      description: 'Terms of Service governing the use of JS Proposal AI.',
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: AppColors.surfaceCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Terms of Service', style: AppText.h3),
            const SizedBox(height: 8),
            Text('Last Updated: October 2026', style: AppText.small),
            const SizedBox(height: 20),
            Text(
              'By accessing or using JS Proposal AI, you agree to be bound by these terms of service and all applicable laws and regulations.',
              style: AppText.body,
            ),
          ],
        ),
      ),
    );
  }
}

/// Placeholder Delete Account Request Page
class JsProposalAiDeleteAccountPage extends StatelessWidget {
  const JsProposalAiDeleteAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _SubPageLayout(
      pageTitle: 'Account Deletion Request — JS Proposal AI',
      badgeText: 'USER DATA MANAGEMENT',
      title: 'Request Account Deletion',
      description: 'Submit a formal request to delete your account and associated data.',
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: AppColors.surfaceCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Account & Data Deletion Request', style: AppText.h3),
            const SizedBox(height: 8),
            Text(
              'Pursuant to Google Play Store & Apple App Store user data policies, you may request permanent deletion of your account and personal data.',
              style: AppText.body,
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => context.go('/contact'),
              icon: const Icon(Icons.email_outlined),
              label: const Text('Contact Support to Process Deletion'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.sand,
                foregroundColor: AppColors.ink,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 404 Not Found Page
class NotFoundPage extends StatelessWidget {
  const NotFoundPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Title(
      title: '404 Page Not Found — Hamayun Saeed',
      color: AppColors.sand,
      child: Scaffold(
        backgroundColor: AppColors.ink,
        body: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 500),
            margin: const EdgeInsets.all(24),
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: AppColors.surfaceCard,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('404', style: AppText.display.copyWith(fontSize: 72, color: AppColors.sand)),
                const SizedBox(height: 12),
                Text('Page Not Found', style: AppText.h3),
                const SizedBox(height: 12),
                Text(
                  'The page you are looking for does not exist or has been moved.',
                  style: AppText.body,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 28),
                ElevatedButton.icon(
                  onPressed: () => context.go('/'),
                  icon: const Icon(Icons.home_rounded),
                  label: const Text('Back to Home Portfolio'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.sand,
                    foregroundColor: AppColors.ink,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
