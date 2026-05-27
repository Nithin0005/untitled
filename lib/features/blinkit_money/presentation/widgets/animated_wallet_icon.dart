import 'package:flutter/material.dart';
import '../painters/wallet_painter.dart';
import '../../../../core/constants/app_dimensions.dart';

class AnimatedWalletIcon extends StatefulWidget {
  final double size;
  final bool enableFloat;

  const AnimatedWalletIcon({
    super.key,
    this.size = AppDimensions.walletIconSize,
    this.enableFloat = true,
  });

  @override
  State<AnimatedWalletIcon> createState() => _AnimatedWalletIconState();
}

class _AnimatedWalletIconState extends State<AnimatedWalletIcon>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _floatAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);

    _floatAnim = Tween<double>(begin: -6.0, end: 6.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enableFloat) return _icon();
    return AnimatedBuilder(
      animation: _floatAnim,
      builder: (_, child) => Transform.translate(
        offset: Offset(0, _floatAnim.value),
        child: child,
      ),
      child: _icon(),
    );
  }

  Widget _icon() => RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          painter: const WalletPainter(),
        ),
      );
}
