import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';
import 'js_proposal_common_widgets.dart';

class JsProposalTermsPage extends StatelessWidget {
  const JsProposalTermsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < kBreakpoint;

    return Title(
      title: 'Terms & Conditions — JS Proposal AI',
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
                      icon: Icons.gavel_outlined,
                    ),
                    const SizedBox(height: 14),
                    Text('Terms & Conditions', style: isMobile ? AppText.h2.copyWith(fontSize: 28) : AppText.h2),
                    const SizedBox(height: 10),
                    Text(
                      'Terms of Service governing the use of JS Proposal AI Mobile Application.',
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
                      _buildSectionHeader('1. Acceptance of Terms'),
                      _buildParagraph(
                        'By downloading, accessing, or using JS Proposal AI ("the Application"), provided by Hamayun Digital Solutions, you agree to be bound by these Terms & Conditions. If you do not agree with any part of these terms, you must not use the Application.',
                      ),

                      _buildSectionHeader('2. Description of Service'),
                      _buildParagraph(
                        'JS Proposal AI provides AI-assisted content generation features for creating freelance job proposals and professional CV documents. The application relies on client inputs and automated AI processing to draft text output.',
                      ),

                      _buildSectionHeader('3. User Responsibilities & Acceptable Use'),
                      _buildParagraph(
                        'You agree to use the Application only for lawful purposes. You must not:',
                      ),
                      _buildBulletPoint('Use the Application to generate misleading, fraudulent, defamatory, or deceptive content.'),
                      _buildBulletPoint('Attempt to reverse engineer, decompile, or tamper with the application or its API protocols.'),
                      _buildBulletPoint('Use automated scripts or bots to abuse the AI text generation features.'),

                      _buildSectionHeader('4. AI Content Output & Disclaimer'),
                      _buildParagraph(
                        'AI-generated proposals and CV copy are provided as automated suggestions. You acknowledge and agree that:',
                      ),
                      _buildBulletPoint('Accuracy Responsibility: You are solely responsible for reviewing, verifying, and editing all generated content before submitting it to clients, job platforms (such as Upwork/Fiverr), or employers.'),
                      _buildBulletPoint('No Employment Guarantee: We do not guarantee client responses, job placement, or hiring outcomes resulting from generated content.'),

                      _buildSectionHeader('5. Intellectual Property & User Ownership'),
                      _buildParagraph(
                        'You retain full ownership rights over the specific proposal text and CV documents created using your inputs in JS Proposal AI. Hamayun Digital Solutions retains all intellectual property rights to the Application codebase, design assets, and branding.',
                      ),

                      _buildSectionHeader('6. Third-Party AI Services & Availability'),
                      _buildParagraph(
                        'The Application incorporates third-party cloud infrastructure and AI processing services. Service availability may be subject to occasional maintenance, API rate limits, or network interruptions. We reserve the right to modify or discontinue features to maintain service security and performance.',
                      ),

                      _buildSectionHeader('7. Limitation of Liability'),
                      _buildParagraph(
                        'To the maximum extent permitted by applicable law, Hamayun Digital Solutions shall not be liable for any indirect, incidental, or consequential damages arising out of your use or inability to use JS Proposal AI.',
                      ),

                      _buildSectionHeader('8. Account Suspension & Deletion'),
                      _buildParagraph(
                        'We reserve the right to suspend or terminate access to users who violate these Terms & Conditions. Users may terminate their account at any time via the Account Deletion page (/apps/js-proposal-ai/delete-account).',
                      ),

                      _buildSectionHeader('9. Changes to Terms'),
                      _buildParagraph(
                        'We reserve the right to update these Terms & Conditions at any time. Continued use of the Application following published updates constitutes acceptance of the modified terms.',
                      ),

                      _buildSectionHeader('10. Contact Information'),
                      _buildParagraph(
                        'For questions regarding these Terms & Conditions, please contact:',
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
                            Text('Hamayun Digital Solutions — Legal Support', style: AppText.bodyStrong),
                            const SizedBox(height: 4),
                            Text('Email: hamayunsaeed48@gmail.com', style: AppText.mono.copyWith(color: AppColors.sand, fontSize: 12)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                      Center(
                        child: OutlinedButton.icon(
                          onPressed: () => context.go('/apps/js-proposal-ai/privacy'),
                          icon: const Icon(Icons.privacy_tip_outlined),
                          label: const Text('View Privacy Policy'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.sand,
                            side: const BorderSide(color: AppColors.border),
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
