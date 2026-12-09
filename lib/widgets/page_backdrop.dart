import 'package:flutter/material.dart';

/// Faint square grid drawn behind the page content.
class GridBackdrop extends StatelessWidget {
  final Widget child;
  const GridBackdrop({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: const _GridPainter(),
      child: child,
    );
  }
}

class _GridPainter extends CustomPainter {
  const _GridPainter();

  static const _cell = 64.0;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..strokeWidth = 1
      ..color = Colors.white.withValues(alpha: 0.028);
    // Centre the grid horizontally so it looks the same at any width.
    final startX = (size.width / 2) % _cell;
    for (var x = startX; x < size.width; x += _cell) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (var y = 0.0; y < size.height; y += _cell) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _GridPainter oldDelegate) => false;
}

/// A soft coloured light, for placing behind hero content.
class GlowSpot extends StatelessWidget {
  final double size;
  final Color color;
  final double opacity;

  const GlowSpot({
    super.key,
    required this.size,
    required this.color,
    this.opacity = 0.18,
  });

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          gradient: RadialGradient(
            colors: [
              color.withValues(alpha: opacity),
              color.withValues(alpha: 0),
            ],
          ),
        ),
      ),
    );
  }
}
