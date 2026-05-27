import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';

class GiftCardRowWidget extends StatelessWidget {
  final VoidCallback? onTap;

  const GiftCardRowWidget({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.iconBg,
                borderRadius: BorderRadius.circular(AppDimensions.radiusS),
              ),
              child: const _GiftCardIcon(),
            ),
            const SizedBox(width: AppDimensions.paddingM),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.claimGiftCard,
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    AppStrings.claimGiftCardSub,
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.textHint, size: 22),
          ],
        ),
      ),
    );
  }
}

class _GiftCardIcon extends StatelessWidget {
  const _GiftCardIcon();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _GiftIconPainter());
  }
}

class _GiftIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    final paint = Paint()
      ..color = AppColors.walletYellow
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(cx, cy + 3), width: 22, height: 16),
        const Radius.circular(2),
      ),
      paint,
    );
    canvas.drawLine(Offset(cx - 11, cy - 3), Offset(cx + 11, cy - 3), paint);
    canvas.drawLine(Offset(cx, cy - 3), Offset(cx, cy + 11), paint);

    final bowPaint = Paint()
      ..color = AppColors.walletYellowLight
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCenter(center: Offset(cx - 3.5, cy - 6), width: 7, height: 6),
      0,
      -3.14,
      false,
      bowPaint,
    );
    canvas.drawArc(
      Rect.fromCenter(center: Offset(cx + 3.5, cy - 6), width: 7, height: 6),
      3.14,
      3.14,
      false,
      bowPaint,
    );
  }

  @override
  bool shouldRepaint(_GiftIconPainter oldDelegate) => false;
}
