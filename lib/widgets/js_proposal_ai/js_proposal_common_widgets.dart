import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';

/// Reusable Section Badge Widget
class JsProposalSectionBadge extends StatelessWidget {
  final String text;
  final IconData? icon;

  const JsProposalSectionBadge({
    super.key,
    required this.text,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.sand.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: AppColors.sand),
            const SizedBox(width: 8),
          ],
          Text(
            text.toUpperCase(),
            style: AppText.mono.copyWith(fontSize: 11, color: AppColors.sandLight),
          ),
        ],
      ),
    );
  }
}

/// Product Header / Navigation Bar for JS Proposal AI
class JsProposalHeader extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onOverviewTap;
  final VoidCallback? onFeaturesTap;
  final VoidCallback? onHowItWorksTap;
  final VoidCallback? onFaqTap;

  const JsProposalHeader({
    super.key,
    this.onOverviewTap,
    this.onFeaturesTap,
    this.onHowItWorksTap,
    this.onFaqTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(72);

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < kBreakpoint;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.ink.withValues(alpha: 0.95),
        border: const Border(bottom: BorderSide(color: AppColors.border, width: 1)),
      ),
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 60),
      child: Row(
        children: [
          // Logo & Branding
          GestureDetector(
            onTap: () => context.go('/apps/js-proposal-ai'),
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.sand, AppColors.tealDark],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    alignment: Alignment.center,
                    child: const Icon(Icons.auto_awesome, color: AppColors.ink, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text('JS Proposal', style: AppText.h4.copyWith(fontSize: 15)),
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.tealDark.withValues(alpha: 0.3),
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(color: AppColors.teal.withValues(alpha: 0.4)),
                            ),
                            child: Text(
                              'AI',
                              style: AppText.mono.copyWith(fontSize: 9, color: AppColors.teal),
                            ),
                          ),
                        ],
                      ),
                      Text('By Hamayun Digital', style: AppText.small.copyWith(fontSize: 11)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const Spacer(),

          if (!isMobile) ...[
            if (onOverviewTap != null)
              _HeaderNavLink(label: 'Overview', onTap: onOverviewTap!),
            if (onFeaturesTap != null)
              _HeaderNavLink(label: 'Features', onTap: onFeaturesTap!),
            if (onHowItWorksTap != null)
              _HeaderNavLink(label: 'How It Works', onTap: onHowItWorksTap!),
            if (onFaqTap != null)
              _HeaderNavLink(label: 'FAQ', onTap: onFaqTap!),
            _HeaderNavLink(
              label: 'Support',
              onTap: () => context.go('/apps/js-proposal-ai/contact'),
            ),
            const SizedBox(width: 16),
            ElevatedButton.icon(
              onPressed: () => context.go('/apps/js-proposal-ai/contact'),
              icon: const Icon(Icons.download_rounded, size: 16),
              label: const Text('Get App'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.sand,
                foregroundColor: AppColors.ink,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                textStyle: AppText.button.copyWith(fontSize: 13),
              ),
            ),
            const SizedBox(width: 12),
            TextButton.icon(
              onPressed: () => context.go('/'),
              icon: const Icon(Icons.arrow_back, size: 14, color: AppColors.mistLight),
              label: Text(
                'Portfolio',
                style: AppText.small.copyWith(color: AppColors.mistLight),
              ),
            ),
          ] else
            IconButton(
              icon: const Icon(Icons.menu_rounded, color: AppColors.paper),
              onPressed: () => _showMobileMenu(context),
            ),
        ],
      ),
    );
  }

  void _showMobileMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surfaceCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36,
            height: 4,
            margin: const EdgeInsets.only(top: 12),
            decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2)),
          ),
          const SizedBox(height: 12),
          ListTile(
            leading: const Icon(Icons.home_outlined, color: AppColors.sand, size: 20),
            title: Text('Product Home', style: AppText.bodyStrong),
            onTap: () {
              Navigator.pop(ctx);
              context.go('/apps/js-proposal-ai');
            },
          ),
          ListTile(
            leading: const Icon(Icons.privacy_tip_outlined, color: AppColors.teal, size: 20),
            title: Text('Privacy Policy', style: AppText.bodyStrong),
            onTap: () {
              Navigator.pop(ctx);
              context.go('/apps/js-proposal-ai/privacy');
            },
          ),
          ListTile(
            leading: const Icon(Icons.gavel_outlined, color: AppColors.teal, size: 20),
            title: Text('Terms & Conditions', style: AppText.bodyStrong),
            onTap: () {
              Navigator.pop(ctx);
              context.go('/apps/js-proposal-ai/terms');
            },
          ),
          ListTile(
            leading: const Icon(Icons.delete_outline, color: AppColors.warning, size: 20),
            title: Text('Account Deletion', style: AppText.bodyStrong),
            onTap: () {
              Navigator.pop(ctx);
              context.go('/apps/js-proposal-ai/delete-account');
            },
          ),
          ListTile(
            leading: const Icon(Icons.support_agent_outlined, color: AppColors.sand, size: 20),
            title: Text('Customer Support', style: AppText.bodyStrong),
            onTap: () {
              Navigator.pop(ctx);
              context.go('/apps/js-proposal-ai/contact');
            },
          ),
          const Divider(color: AppColors.border),
          ListTile(
            leading: const Icon(Icons.person_outline, color: AppColors.mistLight, size: 20),
            title: Text('Return to Portfolio', style: AppText.bodyStrong.copyWith(color: AppColors.mistLight)),
            onTap: () {
              Navigator.pop(ctx);
              context.go('/');
            },
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _HeaderNavLink extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  const _HeaderNavLink({required this.label, required this.onTap});

  @override
  State<_HeaderNavLink> createState() => _HeaderNavLinkState();
}

class _HeaderNavLinkState extends State<_HeaderNavLink> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Text(
            widget.label,
            style: AppText.bodyStrong.copyWith(
              fontSize: 13.5,
              color: _hover ? AppColors.sand : AppColors.mistLight,
            ),
          ),
        ),
      ),
    );
  }
}

/// Custom Product Footer Widget for JS Proposal AI Ecosystem
class JsProposalFooter extends StatelessWidget {
  final bool isMobile;

  const JsProposalFooter({super.key, required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.ink,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: isMobile ? 40 : 60,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [AppColors.sand, AppColors.tealDark],
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.auto_awesome, color: AppColors.ink, size: 18),
                        ),
                        const SizedBox(width: 10),
                        Text('JS Proposal AI', style: AppText.h3.copyWith(fontSize: 18)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 340),
                      child: Text(
                        'AI-Powered Proposal & Professional CV Generator Application.',
                        style: AppText.small,
                      ),
                    ),
                  ],
                ),
              ),
              if (!isMobile) ...[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('LEGAL & COMPLIANCE', style: AppText.mono.copyWith(fontSize: 10)),
                    const SizedBox(height: 12),
                    _FooterLink(
                      label: 'Privacy Policy',
                      onTap: () => context.go('/apps/js-proposal-ai/privacy'),
                    ),
                    _FooterLink(
                      label: 'Terms & Conditions',
                      onTap: () => context.go('/apps/js-proposal-ai/terms'),
                    ),
                    _FooterLink(
                      label: 'Account Deletion',
                      onTap: () => context.go('/apps/js-proposal-ai/delete-account'),
                    ),
                  ],
                ),
                const SizedBox(width: 60),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('SUPPORT & LINKS', style: AppText.mono.copyWith(fontSize: 10)),
                    const SizedBox(height: 12),
                    _FooterLink(
                      label: 'Customer Support',
                      onTap: () => context.go('/apps/js-proposal-ai/contact'),
                    ),
                    _FooterLink(
                      label: 'Portfolio Home',
                      onTap: () => context.go('/'),
                    ),
                    _FooterLink(
                      label: 'Portfolio Contact',
                      onTap: () => context.go('/contact'),
                    ),
                  ],
                ),
              ],
            ],
          ),
          if (isMobile) ...[
            const SizedBox(height: 32),
            const Divider(color: AppColors.border),
            const SizedBox(height: 16),
            Wrap(
              spacing: 16,
              runSpacing: 10,
              children: [
                _FooterLink(
                  label: 'Privacy Policy',
                  onTap: () => context.go('/apps/js-proposal-ai/privacy'),
                ),
                _FooterLink(
                  label: 'Terms & Conditions',
                  onTap: () => context.go('/apps/js-proposal-ai/terms'),
                ),
                _FooterLink(
                  label: 'Account Deletion',
                  onTap: () => context.go('/apps/js-proposal-ai/delete-account'),
                ),
                _FooterLink(
                  label: 'Support',
                  onTap: () => context.go('/apps/js-proposal-ai/contact'),
                ),
                _FooterLink(
                  label: 'Portfolio Home',
                  onTap: () => context.go('/'),
                ),
              ],
            ),
          ],
          const SizedBox(height: 40),
          const Divider(color: AppColors.border),
          const SizedBox(height: 24),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 16,
            runSpacing: 10,
            children: [
              Text(
                '© 2026 Hamayun Digital Solutions. All rights reserved.',
                style: AppText.small.copyWith(fontSize: 12),
              ),
              Text(
                'Built with Flutter Web',
                style: AppText.small.copyWith(fontSize: 12, color: AppColors.sand),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _FooterLink({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: GestureDetector(
        onTap: onTap,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: Text(
            label,
            style: AppText.small.copyWith(color: AppColors.mistLight),
          ),
        ),
      ),
    );
  }
}
