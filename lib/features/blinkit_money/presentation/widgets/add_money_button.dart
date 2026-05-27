import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';

class AddMoneyButton extends StatelessWidget {
  final VoidCallback onTap;

  const AddMoneyButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: AppDimensions.buttonHeight,
        decoration: BoxDecoration(
          color: const Color(0xFF2D7A2D),
          borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        ),
        child: const Center(
          child: Text(
            AppStrings.addMoney,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
            ),
          ),
        ),
      ),
    );
  }
}
