import 'package:flutter/material.dart';
import '../core/theme.dart';

class MagneticButton extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double magneticStrength;
  final bool primary;
  final bool outlined;
  final EdgeInsets padding;
  final String? cursorLabel;

  const MagneticButton({
    super.key,
    required this.child,
    this.onTap,
    this.magneticStrength = 0.3,
    this.primary = true,
    this.outlined = false,
    this.padding = const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
    this.cursorLabel,
  });

  @override
  State<MagneticButton> createState() => _MagneticButtonState();
}

class _MagneticButtonState extends State<MagneticButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _elevationAnimation;
  
  Offset _magneticOffset = Offset.zero;
  bool _isHovered = false;
  bool _isPressed = false;
  Offset _localPosition = Offset.zero;
  Size _buttonSize = Size.zero;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.03).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    _elevationAnimation = Tween<double>(begin: 0, end: 8).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _updateMagneticOffset(Offset globalPosition, RenderBox box) {
    final localPosition = box.globalToLocal(globalPosition);
    final center = Offset(box.size.width / 2, box.size.height / 2);
    final difference = localPosition - center;
    
    setState(() {
      _localPosition = localPosition;
      _buttonSize = box.size;
      _magneticOffset = Offset(
        difference.dx * widget.magneticStrength,
        difference.dy * widget.magneticStrength,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (event) {
        setState(() => _isHovered = true);
        _controller.forward();
      },
      onExit: (event) {
        setState(() {
          _isHovered = false;
          _magneticOffset = Offset.zero;
        });
        _controller.reverse();
      },
      onHover: (event) {
        final box = context.findRenderObject() as RenderBox?;
        if (box != null) {
          _updateMagneticOffset(event.position, box);
        }
      },
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) {
          setState(() => _isPressed = false);
          widget.onTap?.call();
        },
        onTapCancel: () => setState(() => _isPressed = false),
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Transform.translate(
              offset: _magneticOffset,
              child: Transform.scale(
                scale: _isPressed ? 0.97 : _scaleAnimation.value,
                child: _buildButton(),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildButton() {
    final borderGradient = LinearGradient(
      colors: _isHovered
          ? [AppTheme.primary, AppTheme.secondary, AppTheme.accent]
          : [AppTheme.border, AppTheme.border],
    );

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: _isHovered
            ? [
                BoxShadow(
                  color: AppTheme.primary.withValues(alpha: 0.3),
                  blurRadius: _elevationAnimation.value * 2,
                  spreadRadius: _elevationAnimation.value / 4,
                ),
              ]
            : null,
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: widget.outlined ? null : LinearGradient(
            colors: widget.primary
                ? [AppTheme.primary, AppTheme.secondary]
                : [AppTheme.surface, AppTheme.surfaceLight],
          ),
          border: widget.outlined
              ? Border.all(
                  color: _isHovered ? AppTheme.primary : AppTheme.border,
                  width: 1.5,
                )
              : null,
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: widget.padding,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              widget.child,
              if (_isHovered) ...[
                const SizedBox(width: 8),
                AnimatedSlide(
                  duration: const Duration(milliseconds: 200),
                  offset: _isHovered ? Offset.zero : const Offset(-0.5, 0),
                  child: Icon(
                    Icons.arrow_forward,
                    size: 18,
                    color: widget.primary || widget.outlined
                        ? AppTheme.textPrimary
                        : AppTheme.textSecondary,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class MagneticIconButton extends StatefulWidget {
  final IconData icon;
  final String? label;
  final VoidCallback? onTap;
  final String? url;
  final double size;
  final Color? color;

  const MagneticIconButton({
    super.key,
    required this.icon,
    this.label,
    this.onTap,
    this.url,
    this.size = 48,
    this.color,
  });

  @override
  State<MagneticIconButton> createState() => _MagneticIconButtonState();
}

class _MagneticIconButtonState extends State<MagneticIconButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  Offset _magneticOffset = Offset.zero;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() => _isHovered = true);
        _controller.forward();
      },
      onExit: (_) {
        setState(() {
          _isHovered = false;
          _magneticOffset = Offset.zero;
        });
        _controller.reverse();
      },
      onHover: (event) {
        final box = context.findRenderObject() as RenderBox?;
        if (box != null) {
          final local = box.globalToLocal(event.position);
          final center = Offset(box.size.width / 2, box.size.height / 2);
          final diff = local - center;
          setState(() {
            _magneticOffset = Offset(diff.dx * 0.2, diff.dy * 0.2);
          });
        }
      },
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Transform.translate(
              offset: _magneticOffset,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: widget.size,
                height: widget.size,
                decoration: BoxDecoration(
                  color: _isHovered
                      ? AppTheme.surfaceLight
                      : AppTheme.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _isHovered ? AppTheme.primary : AppTheme.border,
                    width: 1,
                  ),
                  boxShadow: _isHovered
                      ? [
                          BoxShadow(
                            color: (widget.color ?? AppTheme.primary)
                                .withValues(alpha: 0.3),
                            blurRadius: 12,
                          ),
                        ]
                      : null,
                ),
                child: Center(
                  child: Icon(
                    widget.icon,
                    size: widget.size * 0.45,
                    color: _isHovered
                        ? (widget.color ?? AppTheme.primary)
                        : AppTheme.textSecondary,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
