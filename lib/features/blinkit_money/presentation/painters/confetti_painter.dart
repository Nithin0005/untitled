import 'dart:math';
import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class ConfettiParticle {
  double x;
  double y;
  double vx;
  double vy;
  double rotation;
  double rotationSpeed;
  double size;
  Color color;
  bool isRect;
  double opacity;

  ConfettiParticle({
    required this.x,
    required this.y,
    required this.vx,
    required this.vy,
    required this.rotation,
    required this.rotationSpeed,
    required this.size,
    required this.color,
    required this.isRect,
    required this.opacity,
  });

  static ConfettiParticle random(Random rng, {bool burst = false}) {
    final color = AppColors.confettiColors[rng.nextInt(AppColors.confettiColors.length)];
    return ConfettiParticle(
      x: rng.nextDouble(),
      y: burst ? 0.4 + rng.nextDouble() * 0.2 : -0.05 - rng.nextDouble() * 0.3,
      vx: (rng.nextDouble() - 0.5) * 0.007,
      vy: burst
          ? -0.012 - rng.nextDouble() * 0.018
          : 0.003 + rng.nextDouble() * 0.005,
      rotation: rng.nextDouble() * pi * 2,
      rotationSpeed: (rng.nextDouble() - 0.5) * 0.12,
      size: 5.0 + rng.nextDouble() * 8.0,
      color: color,
      isRect: rng.nextBool(),
      opacity: 0.75 + rng.nextDouble() * 0.25,
    );
  }
}

class ConfettiPainter extends CustomPainter {
  final List<ConfettiParticle> particles;

  const ConfettiPainter({required this.particles});

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in particles) {
      final paint = Paint()..color = p.color.withValues(alpha: p.opacity);
      final px = p.x * size.width;
      final py = p.y * size.height;

      canvas.save();
      canvas.translate(px, py);
      canvas.rotate(p.rotation);

      if (p.isRect) {
        canvas.drawRect(
          Rect.fromCenter(center: Offset.zero, width: p.size, height: p.size * 0.45),
          paint,
        );
      } else {
        canvas.drawOval(
          Rect.fromCenter(center: Offset.zero, width: p.size * 0.7, height: p.size * 0.35),
          paint,
        );
      }

      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(ConfettiPainter oldDelegate) => true;
}
