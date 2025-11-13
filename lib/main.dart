import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:my_wallet/constant/my_theme.dart';
import 'package:my_wallet/wellat/data/models/wellat_model.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  EasyLocalization.ensureInitialized();
  Hive.registerAdapter(WellatModelAdapter());
  Hive.openBox<WellatModel>('wellat');

  runApp(EasyLocalization(
    supportedLocales: [Locale('ar'),Locale('en')],
      path: 'assets/translation',
      fallbackLocale: Locale('en'),
      child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.system,
      theme:MyTheme.lightTheme,
      darkTheme: MyTheme.DarkTheme,
      supportedLocales: context.supportedLocales,
      localizationsDelegates: context.localizationDelegates,
      locale: context.locale,
    );
  }
}
