import 'package:flutter/material.dart';

class AppConfig extends ChangeNotifier {
  static final AppConfig instance = AppConfig._();
  AppConfig._();

  ThemeMode themeMode = ThemeMode.dark;
  String languageCode = 'en'; // 'en' or 'ar'

  bool get isDark => themeMode == ThemeMode.dark;
  bool get isArabic => languageCode == 'ar';

  void setTheme(String theme) {
    if (theme == 'Dark' || theme == 'داكن') {
      themeMode = ThemeMode.dark;
    } else {
      themeMode = ThemeMode.light;
    }
    notifyListeners();
  }

  void setLanguage(String lang) {
    if (lang == 'Arabic' || lang == 'العربية') {
      languageCode = 'ar';
    } else {
      languageCode = 'en';
    }
    notifyListeners();
  }

  // Localized texts helper
  String tr(String key) {
    if (isArabic) {
      switch (key) {
        case 'Good Morning':
          return 'صباح الخير';
        case 'Here is Some News For You':
          return 'إليك بعض الأخبار اليوم';
        case 'News App':
          return 'تطبيق الأخبار';
        case 'Go To Home':
          return 'الرئيسية';
        case 'Them':
          return 'النسق';
        case 'Language':
          return 'اللغة';
        case 'Dark':
          return 'داكن';
        case 'Light':
          return 'فاتح';
        case 'English':
          return 'الإنجليزية';
        case 'Arabic':
          return 'العربية';
        default:
          return key;
      }
    } else {
      return key;
    }
  }
}
