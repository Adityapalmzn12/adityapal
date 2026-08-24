import 'package:flutter/material.dart';
import '../core/theme.dart';

class SectionWrapper extends StatelessWidget {
  final GlobalKey sectionKey;
  final Widget child;
  final EdgeInsets padding;
  final double? minHeight;
  final Color? backgroundColor;
  final Gradient? backgroundGradient;

  const SectionWrapper({
    super.key,
    required this.sectionKey,
    required this.child,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
    this.minHeight,
    this.backgroundColor,
    this.backgroundGradient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      key: sectionKey,
      constraints: BoxConstraints(
        minHeight: minHeight ?? 400,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        gradient: backgroundGradient,
      ),
      child: Padding(
        padding: Responsive.isMobile(context)
            ? EdgeInsets.symmetric(
                horizontal: 20,
                vertical: padding.vertical,
              )
            : padding,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1400),
            child: child,
          ),
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool animate;
  final Duration delay;

  const SectionTitle({
    super.key,
    required this.title,
    this.subtitle,
    this.animate = true,
    this.delay = Duration.zero,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [AppTheme.primary, AppTheme.secondary, AppTheme.accent],
          ).createShader(bounds),
          child: Text(
            title,
            style: Responsive.isMobile(context)
                ? Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    )
                : Theme.of(context).textTheme.displaySmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 16),
          Text(
            subtitle!,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppTheme.textSecondary,
                ),
          ),
        ],
        const SizedBox(height: 48),
      ],
    );
  }
}

class GradientDivider extends StatelessWidget {
  final double height;
  final List<Color>? colors;

  const GradientDivider({
    super.key,
    this.height = 1,
    this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors ??
              [
                Colors.transparent,
                AppTheme.border,
                AppTheme.primary.withValues(alpha: 0.3),
                AppTheme.border,
                Colors.transparent,
              ],
        ),
      ),
    );
  }
}
