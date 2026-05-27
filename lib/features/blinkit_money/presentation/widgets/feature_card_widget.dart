import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../domain/entities/feature_item.dart';

class FeatureCardWidget extends StatelessWidget {
  final FeatureItem item;

  const FeatureCardWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingM,
        vertical: AppDimensions.paddingM,
      ),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        border: Border.all(color: AppColors.cardBorder, width: 0.5),
      ),
      child: Row(
        children: [
          _FeatureIcon(iconType: item.iconType),
          const SizedBox(width: AppDimensions.paddingM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.1,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  item.subtitle,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12.5,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureIcon extends StatelessWidget {
  final FeatureIconType iconType;

  const _FeatureIcon({required this.iconType});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppDimensions.featureIconSize,
      height: AppDimensions.featureIconSize,
      decoration: BoxDecoration(
        color: AppColors.iconBg,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
      ),
      child: CustomPaint(painter: _FeatureIconPainter(iconType)),
    );
  }
}

class _FeatureIconPainter extends CustomPainter {
  final FeatureIconType iconType;

  const _FeatureIconPainter(this.iconType);

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    switch (iconType) {
      case FeatureIconType.tap:
        _drawTapIcon(canvas, cx, cy);
      case FeatureIconType.wifi:
        _drawWifiIcon(canvas, cx, cy);
      case FeatureIconType.refund:
        _drawRefundIcon(canvas, cx, cy);
    }
  }

  void _drawTapIcon(Canvas canvas, double cx, double cy) {
    final phonePaint = Paint()
      ..color = AppColors.walletYellow
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(cx - 4, cy), width: 16, height: 24),
        const Radius.circular(3),
      ),
      phonePaint,
    );

    final tapPaint = Paint()
      ..color = AppColors.walletYellowLight
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCenter(center: Offset(cx + 7, cy + 4), width: 14, height: 14),
      -0.8,
      1.6,
      false,
      tapPaint,
    );
    canvas.drawCircle(Offset(cx + 7, cy + 4), 2.5, Paint()..color = AppColors.walletYellowLight);
  }

  void _drawWifiIcon(Canvas canvas, double cx, double cy) {
    final phonePaint = Paint()
      ..color = AppColors.walletYellow
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(cx - 3, cy + 2), width: 16, height: 24),
        const Radius.circular(3),
      ),
      phonePaint,
    );

    final wifiPaint = Paint()
      ..color = AppColors.walletYellowLight
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    final wc = Offset(cx + 8, cy - 4);
    for (int i = 1; i <= 3; i++) {
      final r = i * 4.5;
      canvas.drawArc(
        Rect.fromCenter(center: wc, width: r * 2, height: r * 2),
        -2.3,
        1.3,
        false,
        wifiPaint..color = AppColors.walletYellowLight.withValues(alpha: 0.5 + i * 0.16),
      );
    }
    canvas.drawCircle(wc, 2, Paint()..color = AppColors.walletYellowLight);
  }

  void _drawRefundIcon(Canvas canvas, double cx, double cy) {
    final cardPaint = Paint()
      ..color = AppColors.walletYellow
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(cx, cy), width: 26, height: 18),
        const Radius.circular(3),
      ),
      cardPaint,
    );
    canvas.drawLine(
      Offset(cx - 13, cy - 3),
      Offset(cx + 13, cy - 3),
      cardPaint..strokeWidth = 3.0,
    );

    final arrowPaint = Paint()
      ..color = AppColors.walletYellowLight
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCenter(center: Offset(cx + 9, cy + 9), width: 10, height: 10),
      -2.2,
      4.4,
      false,
      arrowPaint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(cx + 9, cy + 3.5)
        ..lineTo(cx + 11.5, cy + 6)
        ..lineTo(cx + 6.5, cy + 6),
      arrowPaint..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(_FeatureIconPainter oldDelegate) => oldDelegate.iconType != iconType;
}
