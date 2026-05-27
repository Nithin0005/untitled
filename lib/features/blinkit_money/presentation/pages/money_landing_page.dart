import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../domain/entities/feature_item.dart';
import '../bloc/money_bloc.dart';
import '../painters/background_painter.dart';
import '../widgets/add_money_button.dart';
import '../widgets/animated_wallet_icon.dart';
import '../widgets/feature_card_widget.dart';
import '../widgets/gift_card_row_widget.dart';
import 'money_celebration_page.dart';

class MoneyLandingPage extends StatefulWidget {
  const MoneyLandingPage({super.key});

  @override
  State<MoneyLandingPage> createState() => _MoneyLandingPageState();
}

class _MoneyLandingPageState extends State<MoneyLandingPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _entranceController;
  late final Animation<double> _fadeAnim;
  late final Animation<Offset> _slideAnim;

  static const _features = [
    FeatureItem(
      title: AppStrings.feature1Title,
      subtitle: AppStrings.feature1Sub,
      iconType: FeatureIconType.tap,
    ),
    FeatureItem(
      title: AppStrings.feature2Title,
      subtitle: AppStrings.feature2Sub,
      iconType: FeatureIconType.wifi,
    ),
    FeatureItem(
      title: AppStrings.feature3Title,
      subtitle: AppStrings.feature3Sub,
      iconType: FeatureIconType.refund,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fadeAnim = CurvedAnimation(parent: _entranceController, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _entranceController, curve: Curves.easeOut));
    _entranceController.forward();
  }

  @override
  void dispose() {
    _entranceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<MoneyBloc, MoneyState>(
      listener: (context, state) {
        if (state is MoneyCelebrating) {
          Navigator.of(context).push(
            PageRouteBuilder(
              pageBuilder: (_, animation, _) => FadeTransition(
                opacity: animation,
                child: const MoneyCelebrationPage(isIntro: false),
              ),
              transitionDuration: const Duration(milliseconds: 500),
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Stack(
          children: [
            const Positioned.fill(
              child: CustomPaint(painter: BackgroundPainter()),
            ),
            SafeArea(
              child: Column(
                children: [
                  _AppBar(),
                  Expanded(
                    child: SlideTransition(
                      position: _slideAnim,
                      child: FadeTransition(
                        opacity: _fadeAnim,
                        child: _Body(features: _features),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AppBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingM,
        vertical: AppDimensions.paddingS,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _CircleButton(
            onTap: () => Navigator.of(context).maybePop(),
            child: const Icon(Icons.chevron_left, color: AppColors.textPrimary, size: 22),
          ),
          _CircleButton(
            onTap: () {},
            child: const Icon(Icons.settings_outlined, color: AppColors.textPrimary, size: 20),
          ),
        ],
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  final Widget child;
  final VoidCallback onTap;

  const _CircleButton({required this.child, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: AppDimensions.appBarIconSize,
        height: AppDimensions.appBarIconSize,
        decoration: const BoxDecoration(
          color: AppColors.arrowIconBg,
          shape: BoxShape.circle,
        ),
        child: Center(child: child),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  final List<FeatureItem> features;

  const _Body({required this.features});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
        child: Column(
          children: [
            const SizedBox(height: AppDimensions.paddingL),
            const AnimatedWalletIcon(size: AppDimensions.walletIconSize),
            const SizedBox(height: AppDimensions.paddingL),
            const _Branding(),
            const SizedBox(height: AppDimensions.paddingXL),
            ...features.map(
              (f) => Padding(
                padding: const EdgeInsets.only(bottom: AppDimensions.paddingS),
                child: FeatureCardWidget(item: f),
              ),
            ),
            const SizedBox(height: AppDimensions.paddingM),
            AddMoneyButton(
              onTap: () => context.read<MoneyBloc>().add(const MoneyAddTapped()),
            ),
            const SizedBox(height: AppDimensions.paddingM),
            const GiftCardRowWidget(),
            const SizedBox(height: AppDimensions.paddingL),
            const _BottomTagline(),
            const SizedBox(height: AppDimensions.paddingL),
          ],
        ),
      ),
    );
  }
}

class _Branding extends StatelessWidget {
  const _Branding();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          AppStrings.blinkit,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 38,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.4,
          ),
        ),
        const Text(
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

class _BottomTagline extends StatelessWidget {
  const _BottomTagline();

  @override
  Widget build(BuildContext context) {
    return Text(
      AppStrings.bottomTagline,
      textAlign: TextAlign.center,
      style: TextStyle(
        color: AppColors.textPrimary.withValues(alpha: 0.12),
        fontSize: 28,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.5,
        height: 1.25,
      ),
    );
  }
}
