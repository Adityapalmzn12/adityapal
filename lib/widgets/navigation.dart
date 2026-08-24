import 'package:flutter/material.dart';
import '../core/theme.dart';

class PortfolioNavigation extends StatefulWidget {
  final String activeSection;
  final Function(String) onSectionTap;
  final double scrollProgress;
  final bool isDark;
  final VoidCallback onThemeToggle;

  const PortfolioNavigation({
    super.key,
    required this.activeSection,
    required this.onSectionTap,
    required this.scrollProgress,
    required this.isDark,
    required this.onThemeToggle,
  });

  @override
  State<PortfolioNavigation> createState() => _PortfolioNavigationState();
}

class _PortfolioNavigationState extends State<PortfolioNavigation> {
  static const List<Map<String, String>> _navItems = [
    {'id': 'hero', 'label': 'Home'},
    {'id': 'about', 'label': 'About'},
    {'id': 'experience', 'label': 'Experience'},
    {'id': 'ai-sdlc', 'label': 'AI-SDLC'},
    {'id': 'projects', 'label': 'Projects'},
    {'id': 'skills', 'label': 'Skills'},
    {'id': 'contact', 'label': 'Contact'},
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    if (isMobile) {
      return _buildMobileNav();
    }

    return _buildDesktopNav();
  }

  Widget _buildDesktopNav() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildLogo(),
          Row(
            children: [
              ..._navItems.map((item) {
                final isActive = widget.activeSection == item['id'];
                return _NavItem(
                  label: item['label']!,
                  isActive: isActive,
                  onTap: () => widget.onSectionTap(item['id']!),
                );
              }),
              const SizedBox(width: 16),
              _ThemeToggle(
                isDark: widget.isDark,
                onToggle: widget.onThemeToggle,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMobileNav() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildLogo(compact: true),
          Row(
            children: [
              _ThemeToggle(
                isDark: widget.isDark,
                onToggle: widget.onThemeToggle,
                compact: true,
              ),
              const SizedBox(width: 12),
              _MobileMenuButton(
                navItems: _navItems,
                activeSection: widget.activeSection,
                onSectionTap: widget.onSectionTap,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLogo({bool compact = false}) {
    return GestureDetector(
      onTap: () => widget.onSectionTap('hero'),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: compact ? 32 : 40,
              height: compact ? 32 : 40,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppTheme.primary, AppTheme.secondary],
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  'A',
                  style: TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: compact ? 16 : 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            if (!compact) ...[
              const SizedBox(width: 12),
              Text(
                'ADITYA',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      letterSpacing: 2,
                    ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatefulWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: widget.isActive || _isHovered
                          ? AppTheme.textPrimary
                          : AppTheme.textSecondary,
                      fontWeight:
                          widget.isActive ? FontWeight.w600 : FontWeight.w400,
                    ),
              ),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 2,
                width: widget.isActive || _isHovered ? 20 : 0,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppTheme.primary, AppTheme.secondary],
                  ),
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MobileMenuButton extends StatefulWidget {
  final List<Map<String, String>> navItems;
  final String activeSection;
  final Function(String) onSectionTap;

  const _MobileMenuButton({
    required this.navItems,
    required this.activeSection,
    required this.onSectionTap,
  });

  @override
  State<_MobileMenuButton> createState() => _MobileMenuButtonState();
}

class _MobileMenuButtonState extends State<_MobileMenuButton>
    with SingleTickerProviderStateMixin {
  bool _isOpen = false;
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() => _isOpen = !_isOpen);
    if (_isOpen) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        GestureDetector(
          onTap: _toggle,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppTheme.border),
            ),
            child: AnimatedCrossFade(
              duration: const Duration(milliseconds: 200),
              crossFadeState: _isOpen
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              firstChild: Icon(Icons.menu, color: AppTheme.textPrimary),
              secondChild: Icon(Icons.close, color: AppTheme.textPrimary),
            ),
          ),
        ),
        AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            if (_animation.value == 0) return const SizedBox.shrink();
            
            return Opacity(
              opacity: _animation.value,
              child: Transform.translate(
                offset: Offset(0, 20 * (1 - _animation.value)),
                child: Container(
                  margin: const EdgeInsets.only(top: 8),
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: AppTheme.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.border),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: widget.navItems.map((item) {
                      final isActive = widget.activeSection == item['id'];
                      return GestureDetector(
                        onTap: () {
                          widget.onSectionTap(item['id']!);
                          _toggle();
                        },
                        child: Container(
                          width: 150,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          color: isActive
                              ? AppTheme.primary.withValues(alpha: 0.1)
                              : Colors.transparent,
                          child: Text(
                            item['label']!,
                            style:
                                Theme.of(context).textTheme.labelLarge?.copyWith(
                                      color: isActive
                                          ? AppTheme.primary
                                          : AppTheme.textSecondary,
                                    ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _ThemeToggle extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggle;
  final bool compact;

  const _ThemeToggle({
    required this.isDark,
    required this.onToggle,
    this.compact = false,
  });

  @override
  State<_ThemeToggle> createState() => _ThemeToggleState();
}

class _ThemeToggleState extends State<_ThemeToggle>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    if (!widget.isDark) {
      _controller.value = 1.0;
    }
  }

  @override
  void didUpdateWidget(_ThemeToggle oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isDark != oldWidget.isDark) {
      if (widget.isDark) {
        _controller.reverse();
      } else {
        _controller.forward();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onToggle,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.all(widget.compact ? 8 : 10),
          decoration: BoxDecoration(
            color: _isHovered
                ? AppTheme.primary.withValues(alpha: 0.1)
                : AppTheme.surface,
            borderRadius: BorderRadius.circular(widget.compact ? 8 : 10),
            border: Border.all(
              color: _isHovered ? AppTheme.primary : AppTheme.border,
            ),
          ),
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Stack(
                alignment: Alignment.center,
                children: [
                  Transform.rotate(
                    angle: _controller.value * 3.14159,
                    child: Opacity(
                      opacity: 1 - _controller.value,
                      child: Icon(
                        Icons.dark_mode,
                        size: widget.compact ? 18 : 20,
                        color: _isHovered
                            ? AppTheme.primary
                            : AppTheme.textSecondary,
                      ),
                    ),
                  ),
                  Transform.rotate(
                    angle: (1 - _controller.value) * 3.14159,
                    child: Opacity(
                      opacity: _controller.value,
                      child: Icon(
                        Icons.light_mode,
                        size: widget.compact ? 18 : 20,
                        color: _isHovered
                            ? AppTheme.warning
                            : AppTheme.textSecondary,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class ScrollProgressIndicator extends StatelessWidget {
  final double progress;

  const ScrollProgressIndicator({
    super.key,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Container(
        height: 3,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppTheme.primary,
              AppTheme.secondary,
              AppTheme.accent,
            ],
            stops: [0, progress, progress],
          ),
        ),
        child: FractionallySizedBox(
          alignment: Alignment.centerLeft,
          widthFactor: progress,
          child: Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.primary, AppTheme.secondary, AppTheme.accent],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primary.withValues(alpha: 0.5),
                  blurRadius: 8,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
