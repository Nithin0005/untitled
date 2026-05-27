import 'dart:math';
import 'package:flutter/material.dart';
import '../painters/confetti_painter.dart';

class ConfettiOverlay extends StatefulWidget {
  final bool burst;

  const ConfettiOverlay({super.key, this.burst = false});

  @override
  State<ConfettiOverlay> createState() => _ConfettiOverlayState();
}

class _ConfettiOverlayState extends State<ConfettiOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  final List<ConfettiParticle> _particles = [];
  final _rng = Random();

  static const _particleCount = 55;

  @override
  void initState() {
    super.initState();
    _spawnParticles();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 60),
    )
      ..addListener(_tick)
      ..forward();
  }

  void _spawnParticles() {
    _particles.clear();
    for (int i = 0; i < _particleCount; i++) {
      _particles.add(ConfettiParticle.random(_rng, burst: widget.burst));
    }
  }

  void _tick() {
    for (final p in _particles) {
      p.x += p.vx;
      p.y += p.vy;
      p.rotation += p.rotationSpeed;

      if (!widget.burst) {
        p.vy += 0.00008;
      } else {
        p.vy += 0.00025;
        p.vx *= 0.992;
      }

      if (p.y > 1.1 || p.x < -0.1 || p.x > 1.1) {
        final fresh = ConfettiParticle.random(_rng, burst: false);
        p
          ..x = fresh.x
          ..y = fresh.y
          ..vx = fresh.vx
          ..vy = fresh.vy
          ..rotation = fresh.rotation
          ..rotationSpeed = fresh.rotationSpeed
          ..size = fresh.size
          ..color = fresh.color
          ..isRect = fresh.isRect
          ..opacity = fresh.opacity;
      }
    }
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        painter: ConfettiPainter(particles: _particles),
        size: Size.infinite,
      ),
    );
  }
}
