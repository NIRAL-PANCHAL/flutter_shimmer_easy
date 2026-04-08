import 'package:flutter/material.dart';

import 'shimmer_config.dart';

/// Paints the moving shimmer gradient inside a rect.
class ShimmerPainter extends CustomPainter {
  ShimmerPainter({
    required this.config,
    required this.progress,
  });

  final ShimmerConfig config;

  /// Animated value from 0.0 to 1.0.
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final (begin, end) = _axisForDirection(config.direction);

    // Highlight band travels from outside-left/top to outside-right/bottom.
    final offset = (progress * 3) - 1;
    final c1 = (offset - 0.35).clamp(0.0, 1.0);
    final c2 = offset.clamp(0.0, 1.0);
    final c3 = (offset + 0.35).clamp(0.0, 1.0);

    final gradient = LinearGradient(
      begin: begin,
      end: end,
      colors: <Color>[
        config.baseColor,
        config.baseColor,
        config.highlightColor,
        config.baseColor,
        config.baseColor,
      ],
      stops: <double>[0.0, c1, c2, c3, 1.0],
    );

    final paint = Paint()..shader = gradient.createShader(rect);

    if (config.borderRadius == BorderRadius.zero) {
      canvas.drawRect(rect, paint);
      return;
    }

    canvas.drawRRect(config.borderRadius.toRRect(rect), paint);
  }

  (Alignment, Alignment) _axisForDirection(ShimmerDirection direction) {
    return switch (direction) {
      ShimmerDirection.ltr =>
        (Alignment.centerLeft, Alignment.centerRight),
      ShimmerDirection.rtl =>
        (Alignment.centerRight, Alignment.centerLeft),
      ShimmerDirection.ttb =>
        (Alignment.topCenter, Alignment.bottomCenter),
      ShimmerDirection.btt =>
        (Alignment.bottomCenter, Alignment.topCenter),
    };
  }

  @override
  bool shouldRepaint(covariant ShimmerPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.config != config;
  }
}
