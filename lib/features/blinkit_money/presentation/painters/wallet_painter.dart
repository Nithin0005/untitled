import 'package:flutter/material.dart';

class WalletPainter extends CustomPainter {
  const WalletPainter();

  @override
  void paint(Canvas canvas, Size size) => drawWalletIcon(canvas, size);

  @override
  bool shouldRepaint(WalletPainter oldDelegate) => false;
}

void drawWalletIcon(Canvas canvas, Size size) {
  final w = size.width;
  final h = size.height;
  final side = w < h ? w : h;
  final dx = (w - side) / 2;
  final dy = (h - side) / 2;
  final offset = side * 0.13;
  final panelSide = side - offset;
  final radius = Radius.circular(panelSide * 0.20);

  canvas.drawRRect(
    RRect.fromRectAndRadius(
      Rect.fromLTWH(dx + offset + side * 0.03, dy + offset + side * 0.05,
          panelSide * 0.96, panelSide * 0.96),
      radius,
    ),
    Paint()
      ..color = Colors.black.withValues(alpha: 0.45)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, side * 0.07),
  );

  final greenRect = Rect.fromLTWH(dx, dy, panelSide, panelSide);
  canvas.drawRRect(
    RRect.fromRectAndRadius(greenRect, radius),
    Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: const [Color(0xFF3A6B20), Color(0xFF1C3A0C)],
      ).createShader(greenRect),
  );

  canvas.drawRRect(
    RRect.fromRectAndRadius(
      Rect.fromLTWH(dx + panelSide * 0.10, dy + 1, panelSide * 0.80, 2.5),
      const Radius.circular(2),
    ),
    Paint()..color = Colors.white.withValues(alpha: 0.15),
  );

  final yellowRect = Rect.fromLTWH(dx + offset, dy + offset, panelSide, panelSide);
  canvas.drawRRect(
    RRect.fromRectAndRadius(yellowRect, radius),
    Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: const [
          Color(0xFFFFE84D),
          Color(0xFFFFCC00),
          Color(0xFFD47800),
        ],
        stops: const [0.0, 0.45, 1.0],
      ).createShader(yellowRect),
  );

  canvas.drawRRect(
    RRect.fromRectAndRadius(
      Rect.fromLTWH(
          dx + offset + panelSide * 0.10, dy + offset + 1, panelSide * 0.80, 2.5),
      const Radius.circular(2),
    ),
    Paint()..color = Colors.white.withValues(alpha: 0.30),
  );

  final fontSize = panelSide * 0.38;
  final tp = TextPainter(
    text: TextSpan(
      text: '₹',
      style: TextStyle(
        color: Colors.white,
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        height: 1.0,
        shadows: [
          Shadow(
            color: Colors.black.withValues(alpha: 0.28),
            offset: const Offset(1, 2),
            blurRadius: 4,
          ),
        ],
      ),
    ),
    textDirection: TextDirection.ltr,
  )..layout();

  final cx = dx + offset + panelSide / 2;
  final cy = dy + offset + panelSide / 2;
  tp.paint(canvas, Offset(cx - tp.width / 2, cy - tp.height / 2));
}
