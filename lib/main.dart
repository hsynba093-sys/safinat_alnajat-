import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/app_provider.dart';
import 'theme/app_themes.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final provider = AppProvider();
  await provider.init();
  runApp(
    ChangeNotifierProvider.value(
      value: provider,
      child: const SafinatAlNajatApp(),
    ),
  );
}

class SafinatAlNajatApp extends StatelessWidget {
  const SafinatAlNajatApp({super.key});

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();
    return MaterialApp(
      title: 'سفينة النجاة',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.buildTheme(
        darkMode: app.darkMode,
        themeId: app.theme,
      ),
      locale: Locale(app.language),
      supportedLocales: const [Locale('ar'), Locale('en')],
      builder: (context, child) {
        return Directionality(
          textDirection:
              app.language == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          child: child!,
        );
      },
      home: const HomeScreen(),
    );
  }
}
