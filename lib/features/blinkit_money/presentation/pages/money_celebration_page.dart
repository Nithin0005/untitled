import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../bloc/money_bloc.dart';
import '../painters/background_painter.dart';
import '../painters/wallet_painter.dart';
import '../widgets/confetti_overlay.dart';
import 'money_landing_page.dart';

class MoneyCelebrationPage extends StatefulWidget {
  final bool isIntro;

  const MoneyCelebrationPage({super.key, this.isIntro = false});

  @override
  State<MoneyCelebrationPage> createState() => _MoneyCelebrationPageState();
}

class _MoneyCelebrationPageState extends State<MoneyCelebrationPage>
    with TickerProviderStateMixin {
  late final AnimationController _walletController;
  late final Animation<double> _walletScale;
  late final Animation<double> _walletFade;

  late final AnimationController _floatController;
  late final Animation<double> _floatOffset;

  late final AnimationController _spinController;
  late final Animation<double> _spinAngle;

  late final AnimationController _textController;
  late final Animation<double> _textFade;
  late final Animation<Offset> _textSlide;

  @override
  void initState() {
    super.initState();

    _walletController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _walletScale = Tween<double>(begin: 0.4, end: 1.0).animate(
      CurvedAnimation(parent: _walletController, curve: Curves.elasticOut),
    );
    _walletFade = CurvedAnimation(parent: _walletController, curve: Curves.easeOut);

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat(reverse: true);
    _floatOffset = Tween<double>(begin: -10.0, end: 10.0).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    _spinController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    _spinAngle = Tween<double>(begin: -0.25, end: 0.12).animate(
      CurvedAnimation(parent: _spinController, curve: Curves.elasticOut),
    );

    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _textFade = CurvedAnimation(parent: _textController, curve: Curves.easeOut);
    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _textController, curve: Curves.easeOut));

    _startSequence();
  }

  Future<void> _startSequence() async {
    await Future.delayed(const Duration(milliseconds: 80));
    _walletController.forward();
    _spinController.forward();
    await Future.delayed(const Duration(milliseconds: 500));
    _textController.forward();

    if (widget.isIntro) {
      await Future.delayed(const Duration(milliseconds: 2200));
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (_, animation, _) => FadeTransition(
            opacity: animation,
            child: const MoneyLandingPage(),
          ),
          transitionDuration: const Duration(milliseconds: 600),
        ),
      );
    }
  }

  @override
  void dispose() {
    _walletController.dispose();
    _floatController.dispose();
    _spinController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          const Positioned.fill(
            child: CustomPaint(painter: BackgroundPainter()),
          ),
          const Positioned.fill(child: ConfettiOverlay(burst: true)),
          const Positioned.fill(child: ConfettiOverlay(burst: false)),
          if (!widget.isIntro)
            SafeArea(
              child: Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: const EdgeInsets.all(AppDimensions.paddingM),
                  child: GestureDetector(
                    onTap: () {
                      context.read<MoneyBloc>().add(const MoneyCelebrationDone());
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      width: AppDimensions.appBarIconSize,
                      height: AppDimensions.appBarIconSize,
                      decoration: const BoxDecoration(
                        color: AppColors.arrowIconBg,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.chevron_left,
                        color: AppColors.textPrimary,
                        size: 22,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedBuilder(
                  animation: Listenable.merge([
                    _walletController,
                    _floatController,
                    _spinController,
                  ]),
                  builder: (_, child) => FadeTransition(
                    opacity: _walletFade,
                    child: Transform.translate(
                      offset: Offset(0, _floatOffset.value),
                      child: Transform.rotate(
                        angle: _spinAngle.value,
                        child: ScaleTransition(scale: _walletScale, child: child),
                      ),
                    ),
                  ),
                  child: RepaintBoundary(
                    child: CustomPaint(
                      size: const Size(
                        AppDimensions.walletIconSizeLarge,
                        AppDimensions.walletIconSizeLarge,
                      ),
                      painter: _CelebrationWalletPainter(),
                    ),
                  ),
                ),
                const SizedBox(height: AppDimensions.paddingL),
                SlideTransition(
                  position: _textSlide,
                  child: FadeTransition(
                    opacity: _textFade,
                    child: const _CelebrationBranding(),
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

class _CelebrationBranding extends StatelessWidget {
  const _CelebrationBranding();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Text(
          AppStrings.blinkit,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 38,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.4,
          ),
        ),
        Text(
          AppStrings.money,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 52,
            fontWeight: FontWeight.w900,
            letterSpacing: 8,
            height: 1.0,
          ),
        ),
      ],
    );
  }
}

class _CelebrationWalletPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) => drawWalletIcon(canvas, size);

  @override
  bool shouldRepaint(_CelebrationWalletPainter oldDelegate) => false;
}
