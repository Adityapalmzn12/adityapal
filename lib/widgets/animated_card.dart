import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../core/theme.dart';

class AnimatedCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final bool enableTilt;
  final double tiltIntensity;
  final EdgeInsets padding;
  final Color? borderColor;
  final Gradient? gradient;

  const AnimatedCard({
    super.key,
    required this.child,
    this.onTap,
    this.enableTilt = true,
    this.tiltIntensity = 0.02,
    this.padding = const EdgeInsets.all(24),
    this.borderColor,
    this.gradient,
  });

  @override
  State<AnimatedCard> createState() => _AnimatedCardState();
}

class _AnimatedCardState extends State<AnimatedCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  
  bool _isHovered = false;
  Offset _localPosition = Offset.zero;
  Size _size = Size.zero;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.02).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Matrix4 get _transform {
    if (!widget.enableTilt || !_isHovered || _size == Size.zero) {
      return Matrix4.identity();
    }

    final center = Offset(_size.width / 2, _size.height / 2);
    final relativePosition = _localPosition - center;
    
    final rotateX = -relativePosition.dy / center.dy * widget.tiltIntensity;
    final rotateY = relativePosition.dx / center.dx * widget.tiltIntensity;

    return Matrix4.identity()
      ..setEntry(3, 2, 0.001)
      ..rotateX(rotateX)
      ..rotateY(rotateY);
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() => _isHovered = true);
        _controller.forward();
      },
      onExit: (_) {
        setState(() => _isHovered = false);
        _controller.reverse();
      },
      onHover: (event) {
        final box = context.findRenderObject() as RenderBox?;
        if (box != null) {
          setState(() {
            _localPosition = box.globalToLocal(event.position);
            _size = box.size;
          });
        }
      },
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Transform(
              transform: _transform,
              alignment: Alignment.center,
              child: Transform.scale(
                scale: _scaleAnimation.value,
                child: _buildCard(),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildCard() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: widget.gradient ??
            LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppTheme.surface,
                AppTheme.surfaceLight.withValues(alpha: 0.5),
              ],
            ),
        border: Border.all(
          color: _isHovered
              ? (widget.borderColor ?? AppTheme.primary.withValues(alpha: 0.5))
              : AppTheme.border,
          width: 1,
        ),
        boxShadow: _isHovered
            ? [
                BoxShadow(
                  color: (widget.borderColor ?? AppTheme.primary)
                      .withValues(alpha: 0.15),
                  blurRadius: 30,
                  offset: const Offset(0, 10),
                ),
              ]
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            if (_isHovered)
              Positioned.fill(
                child: _buildShineEffect(),
              ),
            Padding(
              padding: widget.padding,
              child: widget.child,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShineEffect() {
    if (_size == Size.zero) return const SizedBox.shrink();

    final normalizedX = _localPosition.dx / _size.width;
    final normalizedY = _localPosition.dy / _size.height;

    return Container(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(normalizedX * 2 - 1, normalizedY * 2 - 1),
          radius: 1.5,
          colors: [
            AppTheme.primary.withValues(alpha: 0.1),
            Colors.transparent,
          ],
        ),
      ),
    );
  }
}

class GlowingBorder extends StatefulWidget {
  final Widget child;
  final bool animate;
  final Duration duration;
  final List<Color> colors;
  final double borderWidth;
  final double borderRadius;

  const GlowingBorder({
    super.key,
    required this.child,
    this.animate = true,
    this.duration = const Duration(seconds: 3),
    this.colors = const [
      Color(0xFF6366F1),
      Color(0xFF8B5CF6),
      Color(0xFFEC4899),
      Color(0xFF6366F1),
    ],
    this.borderWidth = 2,
    this.borderRadius = 16,
  });

  @override
  State<GlowingBorder> createState() => _GlowingBorderState();
}

class _GlowingBorderState extends State<GlowingBorder>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    if (widget.animate) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: GlowingBorderPainter(
            progress: _controller.value,
            colors: widget.colors,
            borderWidth: widget.borderWidth,
            borderRadius: widget.borderRadius,
          ),
          child: Padding(
            padding: EdgeInsets.all(widget.borderWidth),
            child: widget.child,
          ),
        );
      },
    );
  }
}

class GlowingBorderPainter extends CustomPainter {
  final double progress;
  final List<Color> colors;
  final double borderWidth;
  final double borderRadius;

  GlowingBorderPainter({
    required this.progress,
    required this.colors,
    required this.borderWidth,
    required this.borderRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(
      borderWidth / 2,
      borderWidth / 2,
      size.width - borderWidth,
      size.height - borderWidth,
    );
    final rrect = RRect.fromRectAndRadius(
      rect,
      Radius.circular(borderRadius),
    );

    final gradient = SweepGradient(
      colors: colors,
      startAngle: progress * 2 * math.pi,
      endAngle: progress * 2 * math.pi + 2 * math.pi,
      transform: GradientRotation(progress * 2 * math.pi),
    );

    final paint = Paint()
      ..shader = gradient.createShader(rect)
      ..strokeWidth = borderWidth
      ..style = PaintingStyle.stroke;

    canvas.drawRRect(rrect, paint);

    final glowPaint = Paint()
      ..shader = gradient.createShader(rect)
      ..strokeWidth = borderWidth * 2
      ..style = PaintingStyle.stroke
      ..maskFilter = const MaskFilter.blur(BlurStyle.outer, 8);

    canvas.drawRRect(rrect, glowPaint);
  }

  @override
  bool shouldRepaint(covariant GlowingBorderPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
