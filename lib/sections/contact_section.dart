import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/theme.dart';
import '../data/portfolio_data.dart';
import '../widgets/section_wrapper.dart';
import '../widgets/scroll_reveal.dart';
import '../widgets/magnetic_button.dart';
import '../widgets/animated_card.dart';

class ContactSection extends StatefulWidget {
  final GlobalKey sectionKey;

  const ContactSection({
    super.key,
    required this.sectionKey,
  });

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowController;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return SectionWrapper(
      sectionKey: widget.sectionKey,
      backgroundGradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppTheme.background,
          AppTheme.primary.withValues(alpha: 0.05),
          AppTheme.secondary.withValues(alpha: 0.03),
          AppTheme.background,
        ],
      ),
      child: Column(
        children: [
          ScrollReveal(
            child: _buildHeadline(isMobile),
          ),
          const SizedBox(height: 48),
          ScrollReveal(
            delay: const Duration(milliseconds: 200),
            child: _buildContactCard(isMobile),
          ),
          const SizedBox(height: 64),
          ScrollReveal(
            delay: const Duration(milliseconds: 400),
            child: _buildSocialLinks(isMobile),
          ),
          const SizedBox(height: 80),
          _buildFooter(isMobile),
        ],
      ),
    );
  }

  Widget _buildHeadline(bool isMobile) {
    return Column(
      children: [
        Text(
          'LET\'S BUILD',
          style: isMobile
              ? Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: 4,
                  )
              : Theme.of(context).textTheme.displaySmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: 6,
                  ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        AnimatedBuilder(
          animation: _glowController,
          builder: (context, child) {
            return ShaderMask(
              shaderCallback: (bounds) => LinearGradient(
                colors: [
                  AppTheme.primary,
                  AppTheme.secondary,
                  AppTheme.accent,
                  AppTheme.primary,
                ],
                stops: [
                  0,
                  _glowController.value,
                  _glowController.value + 0.3,
                  1,
                ],
              ).createShader(bounds),
              child: Text(
                'SOMETHING AMAZING',
                style: isMobile
                    ? Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          letterSpacing: 4,
                          color: Colors.white,
                        )
                    : Theme.of(context).textTheme.displaySmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          letterSpacing: 6,
                          color: Colors.white,
                        ),
                textAlign: TextAlign.center,
              ),
            );
          },
        ),
        const SizedBox(height: 24),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Text(
            'I\'m always open to discussing new projects, opportunities, and partnerships. '
            'Let\'s connect and explore how we can create something impactful together.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppTheme.textSecondary,
                  height: 1.8,
                ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  Widget _buildContactCard(bool isMobile) {
    return GlowingBorder(
      colors: const [
        AppTheme.primary,
        AppTheme.secondary,
        AppTheme.accent,
        AppTheme.primary,
      ],
      borderRadius: 20,
      child: Container(
        width: isMobile ? double.infinity : 500,
        padding: EdgeInsets.all(isMobile ? 24 : 40),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppTheme.primary, AppTheme.secondary],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primary.withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const Center(
                child: Text(
                  'A',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              PortfolioData.name,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              PortfolioData.role,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
            ),
            const SizedBox(height: 24),
            _buildContactInfo(Icons.email_outlined, PortfolioData.email, 'mailto:${PortfolioData.email}'),
            const SizedBox(height: 12),
            _buildContactInfo(Icons.phone_outlined, PortfolioData.phone, 'tel:${PortfolioData.phone.replaceAll(' ', '')}'),
            const SizedBox(height: 12),
            _buildContactInfo(Icons.location_on_outlined, PortfolioData.location, null),
            const SizedBox(height: 32),
            MagneticButton(
              onTap: () => _launchEmail(),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.email_outlined, size: 20, color: Colors.white),
                  const SizedBox(width: 12),
                  Text(
                    'Let\'s Connect',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactInfo(IconData icon, String text, String? url) {
    return GestureDetector(
      onTap: url != null
          ? () async {
              final uri = Uri.parse(url);
              if (await canLaunchUrl(uri)) {
                await launchUrl(uri);
              }
            }
          : null,
      child: MouseRegion(
        cursor: url != null ? SystemMouseCursors.click : SystemMouseCursors.basic,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: AppTheme.background.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppTheme.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 18, color: AppTheme.primary),
              const SizedBox(width: 10),
              Text(
                text,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.textPrimary,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialLinks(bool isMobile) {
    return Column(
      children: [
        Text(
          'FIND ME ON',
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: AppTheme.textMuted,
                letterSpacing: 2,
              ),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          alignment: WrapAlignment.center,
          children: [
            _SocialButton(
              iconWidget: const FaIcon(FontAwesomeIcons.github),
              label: 'GitHub',
              url: PortfolioData.github,
              color: const Color(0xFFFFFFFF),
            ),
            _SocialButton(
              iconWidget: const FaIcon(FontAwesomeIcons.linkedin),
              label: 'LinkedIn',
              url: PortfolioData.linkedin,
              color: const Color(0xFF0A66C2),
            ),
            _SocialButton(
              iconWidget: const FaIcon(FontAwesomeIcons.envelope),
              label: 'Email',
              url: 'mailto:${PortfolioData.email}',
              color: AppTheme.primary,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFooter(bool isMobile) {
    return Column(
      children: [
        Container(
          height: 1,
          margin: const EdgeInsets.symmetric(horizontal: 40),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.transparent,
                AppTheme.border,
                AppTheme.primary.withValues(alpha: 0.3),
                AppTheme.border,
                Colors.transparent,
              ],
            ),
          ),
        ),
        const SizedBox(height: 32),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Crafted with ',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.textMuted,
                  ),
            ),
            const FaIcon(
              FontAwesomeIcons.heart,
              size: 12,
              color: AppTheme.accent,
            ),
            Text(
              ' using ',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.textMuted,
                  ),
            ),
            ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                colors: [Color(0xFF02569B), Color(0xFF13B9FD)],
              ).createShader(bounds),
              child: Text(
                'Flutter',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          '© ${DateTime.now().year} ${PortfolioData.name}. All rights reserved.',
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppTheme.textMuted,
              ),
        ),
      ],
    );
  }

  Future<void> _launchEmail() async {
    final uri = Uri.parse('mailto:${PortfolioData.email}');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}

class _SocialButton extends StatefulWidget {
  final Widget iconWidget;
  final String label;
  final String url;
  final Color color;

  const _SocialButton({
    required this.iconWidget,
    required this.label,
    required this.url,
    required this.color,
  });

  @override
  State<_SocialButton> createState() => _SocialButtonState();
}

class _SocialButtonState extends State<_SocialButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () async {
          final uri = Uri.parse(widget.url);
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri);
          }
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          decoration: BoxDecoration(
            color: _isHovered
                ? widget.color.withValues(alpha: 0.1)
                : AppTheme.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _isHovered ? widget.color : AppTheme.border,
            ),
            boxShadow: _isHovered
                ? [
                    BoxShadow(
                      color: widget.color.withValues(alpha: 0.2),
                      blurRadius: 16,
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconTheme(
                data: IconThemeData(
                  size: 20,
                  color: _isHovered ? widget.color : AppTheme.textSecondary,
                ),
                child: widget.iconWidget,
              ),
              const SizedBox(width: 12),
              Text(
                widget.label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: _isHovered ? widget.color : AppTheme.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
              ),
              if (_isHovered) ...[
                const SizedBox(width: 8),
                Icon(
                  Icons.arrow_outward,
                  size: 16,
                  color: widget.color,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
