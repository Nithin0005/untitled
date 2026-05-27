import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'features/blinkit_money/presentation/bloc/money_bloc.dart';
import 'features/blinkit_money/presentation/pages/money_celebration_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MoneyBloc()..add(const MoneyStarted()),
      child: MaterialApp(
        title: 'Nithin Reddy Talla',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        home: const MoneyCelebrationPage(isIntro: true),
      ),
    );
  }
}
