import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import 'section_header.dart';
import 'fade_in_widget.dart';

class ProductsShowcaseSection extends StatelessWidget {
  final bool isMobile;
  const ProductsShowcaseSection({super.key, required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: isMobile ? 60 : 120,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FadeInOnScroll(
            child: SectionHeader(
              eyebrow: '03 — PRODUCTS',
              title: 'Our Products',
              subtitle: 'Digital products built by Hamayun Digital.',
              isMobile: isMobile,
            ),
          ),
          const SizedBox(height: 52),
          FadeInOnScroll(
            delay: const Duration(milliseconds: 100),
            child: Container(
              padding: EdgeInsets.all(isMobile ? 24 : 40),
              decoration: BoxDecoration(
                color: AppColors.surfaceCard,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.sand.withValues(alpha: 0.3)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.25),
                    blurRadius: 40,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Badge & Header Row
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [AppColors.sand, AppColors.tealDark],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.auto_awesome, color: AppColors.ink, size: 26),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text('JS Proposal AI', style: AppText.h3.copyWith(fontSize: isMobile ? 20 : 24)),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: AppColors.tealDark.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(color: AppColors.teal.withValues(alpha: 0.4)),
                                  ),
                                  child: Text('FEATURED APP', style: AppText.mono.copyWith(fontSize: 10, color: AppColors.teal)),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text('AI-Powered Proposal & Professional CV Generator Application', style: AppText.small),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Description
                  Text(
                    'Your AI-powered mobile assistant for creating tailored freelance proposals and polished CV documents. Save time, improve client response rates on Upwork & Fiverr, and export A4 formatted PDFs on the go.',
                    style: AppText.body.copyWith(fontSize: isMobile ? 14.5 : 16),
                  ),
                  const SizedBox(height: 28),

                  // Modules Overview Cards
                  isMobile
                      ? Column(
                          children: [
                            _buildModuleCard(
                              title: 'AI Proposal Generator',
                              desc: 'Draft personalized client proposals tailored to job descriptions, budgets, and selected tones in seconds.',
                              icon: Icons.description_outlined,
                            ),
                            const SizedBox(height: 16),
                            _buildModuleCard(
                              title: 'AI CV Generator',
                              desc: 'Build structured professional resumes with AI summaries and export print-ready A4 PDF files.',
                              icon: Icons.badge_outlined,
                            ),
                          ],
                        )
                      : Row(
                          children: [
                            Expanded(
                              child: _buildModuleCard(
                                title: 'AI Proposal Generator',
                                desc: 'Draft personalized client proposals tailored to job descriptions, budgets, and selected tones in seconds.',
                                icon: Icons.description_outlined,
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: _buildModuleCard(
                                title: 'AI CV Generator',
                                desc: 'Build structured professional resumes with AI summaries and export print-ready A4 PDF files.',
                                icon: Icons.badge_outlined,
                              ),
                            ),
                          ],
                        ),
                  const SizedBox(height: 32),

                  // Action Button Row
                  Wrap(
                    spacing: 16,
                    runSpacing: 12,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () => context.go('/apps/js-proposal-ai'),
                        icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                        label: const Text('Explore Product'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.sand,
                          foregroundColor: AppColors.ink,
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          textStyle: AppText.button,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceLight,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.shop_outlined, size: 16, color: AppColors.sand),
                            const SizedBox(width: 8),
                            Text('Google Play Launching Soon', style: AppText.small.copyWith(fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModuleCard({required String title, required String desc, required IconData icon}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.sand, size: 24),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppText.bodyStrong.copyWith(fontSize: 15)),
                const SizedBox(height: 6),
                Text(desc, style: AppText.small.copyWith(fontSize: 13, height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
