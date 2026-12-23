import 'package:flutter/material.dart';
import 'app_config.dart';
import 'splash_screen.dart';

void main() {
  runApp(const NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppConfig.instance,
      builder: (context, child) {
        final config = AppConfig.instance;

        return MaterialApp(
          title: 'News App',
          debugShowCheckedModeBanner: false,
          themeMode: config.themeMode,
          theme: ThemeData(
            brightness: Brightness.light,
            scaffoldBackgroundColor: Colors.white,
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.black,
              brightness: Brightness.light,
            ),
            useMaterial3: true,
          ),
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            scaffoldBackgroundColor: const Color(0xFF171717),
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.black,
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
          ),
          builder: (context, childWidget) {
            return Directionality(
              textDirection: config.isArabic ? TextDirection.rtl : TextDirection.ltr,
              child: childWidget ?? const SizedBox(),
            );
          },
          home: const SplashScreen(),
        );
      },
    );
  }
}
