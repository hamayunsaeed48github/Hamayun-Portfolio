import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';
import 'js_proposal_common_widgets.dart';

class JsProposalPrivacyPage extends StatelessWidget {
  const JsProposalPrivacyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < kBreakpoint;

    return Title(
      title: 'Privacy Policy — JS Proposal AI',
      color: AppColors.sand,
      child: Scaffold(
        backgroundColor: AppColors.ink,
        appBar: const JsProposalHeader(),
        body: SingleChildScrollView(
          child: Column(
            children: [
              // Header Banner
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 24 : 80,
                  vertical: isMobile ? 40 : 60,
                ),
                color: AppColors.surface,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const JsProposalSectionBadge(
                      text: 'LEGAL & COMPLIANCE',
                      icon: Icons.privacy_tip_outlined,
                    ),
                    const SizedBox(height: 14),
                    Text('Privacy Policy', style: isMobile ? AppText.h2.copyWith(fontSize: 28) : AppText.h2),
                    const SizedBox(height: 10),
                    Text(
                      'Official Privacy Policy for JS Proposal AI Mobile Application.',
                      style: AppText.body,
                    ),
                    const SizedBox(height: 8),
                    Text('Effective Date: October 18, 2026', style: AppText.mono.copyWith(color: AppColors.sand, fontSize: 11)),
                  ],
                ),
              ),

              // Content Body
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 20 : 80,
                  vertical: isMobile ? 32 : 60,
                ),
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 900),
                  padding: EdgeInsets.all(isMobile ? 24 : 40),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceCard,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSectionHeader('1. Overview & Commitment'),
                      _buildParagraph(
                        'JS Proposal AI ("we", "our", or "us"), developed by Hamayun Digital Solutions, respects your privacy and is committed to protecting your personal data. This Privacy Policy explains how our mobile application collects, uses, processes, stores, and protects your information when you use our services.',
                      ),

                      _buildSectionHeader('2. Information We Collect'),
                      _buildParagraph(
                        'We collect information necessary to provide and improve the functionality of JS Proposal AI:',
                      ),
                      _buildBulletPoint('Account Information: Registered email address, display name, and authentication identifiers managed via secure Firebase Authentication.'),
                      _buildBulletPoint('User Input Content: Job titles, project descriptions, client requirements, work experience, education history, and skills entered into the Proposal Generator or CV Generator.'),
                      _buildBulletPoint('Device & Technical Telemetry: App version, operating system, basic analytics, and crash logs to maintain app stability.'),

                      _buildSectionHeader('3. Local Storage vs. Remote Processing'),
                      _buildParagraph(
                        'We distinguish between local device storage and temporary backend processing:',
                      ),
                      _buildBulletPoint('Local Device Storage: Saved templates, generated proposal history, and local CV drafts are stored securely on your device (using local storage / SQLite). You can clear this data at any time through the application.'),
                      _buildBulletPoint('Temporary AI API Processing: Text prompts entered for proposal or CV generation are transmitted securely via encrypted HTTPS endpoints to AI models (such as OpenAI or Gemini API) solely to process and generate output text.'),

                      _buildSectionHeader('4. AI Service Provider Data Handling'),
                      _buildParagraph(
                        'When you generate proposals or CV content using JS Proposal AI, inputs are processed through enterprise API services (e.g., OpenAI / Gemini API). Enterprise API data processing agreements ensure that inputs are used strictly for stateless inference and are not retained to train public AI models.',
                      ),

                      _buildSectionHeader('5. Third-Party Services'),
                      _buildParagraph(
                        'JS Proposal AI integrates trusted third-party service infrastructure to operate securely:',
                      ),
                      _buildBulletPoint('Firebase Authentication & Firestore: Manages user login sessions and user data securely.'),
                      _buildBulletPoint('Google Play Services: Facilitates application delivery and updates via Google Play Store.'),

                      _buildSectionHeader('6. Data Security Measures'),
                      _buildParagraph(
                        'We implement industry-standard security safeguards to protect your personal data:',
                      ),
                      _buildBulletPoint('All network communications are encrypted in transit using SSL/TLS protocols.'),
                      _buildBulletPoint('Authentication tokens and sensitive credentials are encrypted using secure device storage APIs.'),

                      _buildSectionHeader('7. Account & Data Deletion'),
                      _buildParagraph(
                        'You have the right to request permanent deletion of your account and associated personal data at any time:',
                      ),
                      _buildBulletPoint('Self-Service Deletion Request: Visit our dedicated Account Deletion Page (/apps/js-proposal-ai/delete-account) to submit a formal data removal request.'),
                      _buildBulletPoint('Processing Timeline: Deletion requests are verified and processed within 24 to 48 hours.'),

                      _buildSectionHeader('8. Children\'s Privacy'),
                      _buildParagraph(
                        'JS Proposal AI is designed for professional freelancers and job seekers. We do not knowingly collect personal data from children under 13 (or under 16 in certain jurisdictions). If you become aware that a child has provided us with personal information, please contact us.',
                      ),

                      _buildSectionHeader('9. Policy Updates'),
                      _buildParagraph(
                        'We may update this Privacy Policy periodically to reflect app updates or regulatory changes. The latest revision date will always be displayed at the top of this policy.',
                      ),

                      _buildSectionHeader('10. Contact Information'),
                      _buildParagraph(
                        'If you have questions, concerns, or requests regarding this Privacy Policy or your data privacy rights, please contact our support team:',
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceLight,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Hamayun Digital Solutions — Customer Support', style: AppText.bodyStrong),
                            const SizedBox(height: 4),
                            Text('Email: hamayunsaeed48@gmail.com', style: AppText.mono.copyWith(color: AppColors.sand, fontSize: 12)),
                            const SizedBox(height: 4),
                            Text('Support Link: https://www.hamayundigital.com/apps/js-proposal-ai/contact', style: AppText.small),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                      Center(
                        child: ElevatedButton.icon(
                          onPressed: () => context.go('/apps/js-proposal-ai/contact'),
                          icon: const Icon(Icons.email_outlined),
                          label: const Text('Contact Privacy Support'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.sand,
                            foregroundColor: AppColors.ink,
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              JsProposalFooter(isMobile: isMobile),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 28, bottom: 12),
      child: Text(title, style: AppText.h3.copyWith(fontSize: 19)),
    );
  }

  Widget _buildParagraph(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(text, style: AppText.body),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 12, bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(color: AppColors.sand, fontSize: 18, fontWeight: FontWeight.bold)),
          Expanded(child: Text(text, style: AppText.body.copyWith(fontSize: 14.5))),
        ],
      ),
    );
  }
}
