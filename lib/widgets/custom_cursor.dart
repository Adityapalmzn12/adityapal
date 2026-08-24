import 'package:flutter/material.dart';
import '../core/theme.dart';

class CustomCursorOverlay extends StatefulWidget {
  final Offset position;
  final String hoverTarget;
  final bool isHovering;
  final bool enabled;

  const CustomCursorOverlay({
    super.key,
    required this.position,
    required this.hoverTarget,
    required this.isHovering,
    this.enabled = true,
  });

  @override
  State<CustomCursorOverlay> createState() => _CustomCursorOverlayState();
}

class _CustomCursorOverlayState extends State<CustomCursorOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 2.5).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    _opacityAnimation = Tween<double>(begin: 0.6, end: 0.15).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
  }

  @override
  void didUpdateWidget(CustomCursorOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isHovering && !oldWidget.isHovering) {
      _controller.forward();
    } else if (!widget.isHovering && oldWidget.isHovering) {
      _controller.reverse();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String get _cursorLabel {
    switch (widget.hoverTarget.toLowerCase()) {
      case 'github':
        return 'GITHUB';
      case 'linkedin':
        return 'LINKEDIN';
      case 'resume':
        return 'VIEW';
      case 'project':
        return 'EXPLORE';
      case 'contact':
        return 'CONNECT';
      case 'architecture':
        return 'EXPLORE';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) return const SizedBox.shrink();

    return Positioned(
      left: widget.position.dx - 12,
      top: widget.position.dy - 12,
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final showLabel = widget.isHovering && _cursorLabel.isNotEmpty;
            
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 24 * _scaleAnimation.value,
                  height: 24 * _scaleAnimation.value,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppTheme.primary.withValues(alpha: _opacityAnimation.value),
                    border: Border.all(
                      color: AppTheme.primary.withValues(alpha: 0.8),
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.primary.withValues(alpha: 0.3),
                        blurRadius: 12 * _scaleAnimation.value,
                      ),
                    ],
                  ),
                  child: showLabel
                      ? Center(
                          child: AnimatedOpacity(
                            duration: const Duration(milliseconds: 150),
                            opacity: showLabel ? 1.0 : 0.0,
                            child: Text(
                              _cursorLabel,
                              style: TextStyle(
                                color: AppTheme.textPrimary,
                                fontSize: 8,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        )
                      : null,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class CursorHoverRegion extends StatelessWidget {
  final Widget child;
  final String target;
  final ValueChanged<String>? onHoverChanged;

  const CursorHoverRegion({
    super.key,
    required this.child,
    required this.target,
    this.onHoverChanged,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => onHoverChanged?.call(target),
      onExit: (_) => onHoverChanged?.call(''),
      child: child,
    );
  }
}
