import 'package:flutter/material.dart';

class AppTheme {
  // ألوان الوضع الفاتح
  static const Color primaryLight = Color(0xFF1a5fb4);
  static const Color secondaryLight = Color(0xFF2e8de6);
  static const Color accentLight = Color(0xFFf39c12);
  static const Color bgLight = Color(0xFFf5f7fa);
  static const Color surfaceLight = Color(0xFFffffff);
  static const Color textLight = Color(0xFF2c3e50);
  static const Color textSecondaryLight = Color(0xFF7f8c8d);
  static const Color borderLight = Color(0xFFdce1e6);
  static const Color successColor = Color(0xFF27ae60);
  static const Color warningColor = Color(0xFFf1c40f);
  static const Color dangerColor = Color(0xFFe74c3c);
  static const Color infoColor = Color(0xFF3498db);
  static const Color loveColor = Color(0xFFe84393);
  static const Color saveColor = Color(0xFF0984e3);

  // ألوان الوضع الداكن
  static const Color primaryDark = Color(0xFF5dade2);
  static const Color secondaryDark = Color(0xFF85c1e9);
  static const Color accentDark = Color(0xFFf7dc6f);
  static const Color bgDark = Color(0xFF121826);
  static const Color surfaceDark = Color(0xFF1e293b);
  static const Color textDark = Color(0xFFe2e8f0);
  static const Color textSecondaryDark = Color(0xFF94a3b8);
  static const Color borderDark = Color(0xFF334155);

  /// الثيمات الأسطورية: id => (primary, secondary, accent)
  static final Map<String, List<Color>> legendaryThemes = {
    'ahlulbayt': [Color(0xFF8b0000), Color(0xFFc53030), Color(0xFFd69e2e)],
    'imam-ali': [Color(0xFF2d3748), Color(0xFF4a5568), Color(0xFFecc94b)],
    'fatima-zahra': [Color(0xFF9b2c2c), Color(0xFFc53030), Color(0xFFfed7d7)],
    'imam-hussein': [Color(0xFF742a2a), Color(0xFF9b2c2c), Color(0xFFfbd38d)],
    'imam-mahdi': [Color(0xFF2c5282), Color(0xFF3182ce), Color(0xFF9ae6b4)],
    'karbala': [Color(0xFF7b341e), Color(0xFF9c4221), Color(0xFFf6ad55)],
    'najaf': [Color(0xFF234e52), Color(0xFF285e61), Color(0xFF81e6d9)],
    'kufa': [Color(0xFF5d4037), Color(0xFF795548), Color(0xFFffab91)],
    'mashhad': [Color(0xFF00695c), Color(0xFF00897b), Color(0xFF80cbc4)],
    'qom': [Color(0xFF4a148c), Color(0xFF6a1b9a), Color(0xFFce93d8)],
    'jannah': [Color(0xFF1b5e20), Color(0xFF2e7d32), Color(0xFFa5d6a7)],
    'noor': [Color(0xFF01579b), Color(0xFF0277bd), Color(0xFF80d8ff)],
    'rehma': [Color(0xFF880e4f), Color(0xFFad1457), Color(0xFFf8bbd0)],
    'wilayah': [Color(0xFF004d40), Color(0xFF00695c), Color(0xFF80cbc4)],
    'tawheed': [Color(0xFF311b92), Color(0xFF4527a0), Color(0xFFb388ff)],
    'imamate': [Color(0xFFbf360c), Color(0xFFd84315), Color(0xFFffab91)],
    'adl': [Color(0xFF33691e), Color(0xFF558b2f), Color(0xFFc5e1a5)],
    'nubuwwah': [Color(0xFF0d47a1), Color(0xFF1565c0), Color(0xFF90caf9)],
    'maad': [Color(0xFF4a148c), Color(0xFF6a1b9a), Color(0xFFe1bee7)],
    'quranic': [Color(0xFF1a237e), Color(0xFF283593), Color(0xFFc5cae9)],
    'zahraa': [Color(0xFF9c27b0), Color(0xFFba68c8), Color(0xFFf3e5f5)],
    'abbas': [Color(0xFF1565c0), Color(0xFF42a5f5), Color(0xFFbbdefb)],
    'kazim': [Color(0xFF00838f), Color(0xFF00bcd4), Color(0xFFb2ebf2)],
    'rida': [Color(0xFF558b2f), Color(0xFF7cb342), Color(0xFFdcedc8)],
    'jawad': [Color(0xFF6a1b9a), Color(0xFF9c4dcc), Color(0xFFe1bee7)],
    'hadi': [Color(0xFF00838f), Color(0xFF00acc1), Color(0xFFb2dfdb)],
    'askari': [Color(0xFF5d4037), Color(0xFF8d6e63), Color(0xFFd7ccc8)],
    'shia': [Color(0xFFd32f2f), Color(0xFFf44336), Color(0xFFffcdd2)],
    'arbaeen': [Color(0xFF5d4037), Color(0xFF795548), Color(0xFFd7ccc8)],
    'ashura': [Color(0xFFc62828), Color(0xFFef5350), Color(0xFFffcdd2)],
    'noorania': [Color(0xFF0c2461), Color(0xFF1e3799), Color(0xFF4a69bd)],
    'mohammadi': [Color(0xFF079992), Color(0xFF38ada9), Color(0xFF78e08f)],
    'alawi': [Color(0xFFb71540), Color(0xFFe55039), Color(0xFFf6b93b)],
    'hasani': [Color(0xFF1e3799), Color(0xFF4a69bd), Color(0xFF60a3bc)],
    'hussaini': [Color(0xFF6f1e51), Color(0xFF833471), Color(0xFFed4c67)],
    'sajjadi': [Color(0xFF006266), Color(0xFF009432), Color(0xFFa3cb38)],
    'baqeri': [Color(0xFF1289a7), Color(0xFF12cbc4), Color(0xFFc4e538)],
    'sadiq': [Color(0xFF5758bb), Color(0xFF9980fa), Color(0xFFed4c67)],
    'kadhim': [Color(0xFF1b1464), Color(0xFF5758bb), Color(0xFF12cbc4)],
    'jawadi': [Color(0xFF833471), Color(0xFFed4c67), Color(0xFFf6b93b)],
    'hadi-naskh': [Color(0xFF079992), Color(0xFF38ada9), Color(0xFF78e08f)],
    'askari-noor': [Color(0xFF0c2461), Color(0xFF1e3799), Color(0xFF4a69bd)],
    'mahdawi': [Color(0xFF009432), Color(0xFF00b894), Color(0xFF55efc4)],
    'ridhawi': [Color(0xFF6d214f), Color(0xFFb33771), Color(0xFFfd79a8)],
  };

  /// أسماء الثيمات للعرض
  static const Map<String, String> themeTitles = {
    'ahlulbayt': 'أهل البيت',
    'imam-ali': 'الإمام علي',
    'fatima-zahra': 'فاطمة الزهراء',
    'imam-hussein': 'الإمام الحسين',
    'imam-mahdi': 'الإمام المهدي',
    'karbala': 'كربلاء',
    'najaf': 'النجف',
    'kufa': 'الكوفة',
    'mashhad': 'مشهد',
    'qom': 'قم',
    'jannah': 'الجنة',
    'noor': 'النور',
    'rehma': 'الرحمة',
    'wilayah': 'الولاية',
    'tawheed': 'التوحيد',
    'imamate': 'الإمامة',
    'adl': 'العدل',
    'nubuwwah': 'النبوة',
    'maad': 'المعاد',
    'quranic': 'قرآني',
    'zahraa': 'الزهراء',
    'abbas': 'العباس',
    'kazim': 'الكاظم',
    'rida': 'الرضا',
    'jawad': 'الجواد',
    'hadi': 'الهادي',
    'askari': 'العسكري',
    'shia': 'شيعي',
    'arbaeen': 'أربعين',
    'ashura': 'عاشوراء',
    'noorania': 'نورانية',
    'mohammadi': 'محمدي',
    'alawi': 'علوي',
    'hasani': 'حسني',
    'hussaini': 'حسيني',
    'sajjadi': 'سجادي',
    'baqeri': 'باقري',
    'sadiq': 'صادق',
    'kadhim': 'كاظم',
    'jawadi': 'جوادي',
    'hadi-naskh': 'هادي نسخ',
    'askari-noor': 'عسكري نور',
    'mahdawi': 'مهدوي',
    'ridhawi': 'رضوي',
  };

  /// بناء الثيم
  static ThemeData buildTheme({
    required bool darkMode,
    required String themeId,
  }) {
    final t = legendaryThemes[themeId] ?? legendaryThemes['ahlulbayt']!;
    final Color primary = t[0];
    final Color secondary = t[1];
    final Color accent = t[2];

    final Color background = darkMode ? bgDark : bgLight;
    final Color surface = darkMode ? surfaceDark : surfaceLight;
    final Color text = darkMode ? textDark : textLight;
    final Color textSecondary = darkMode ? textSecondaryDark : textSecondaryLight;
    final Color border = darkMode ? borderDark : borderLight;

    return ThemeData(
      useMaterial3: true,
      brightness: darkMode ? Brightness.dark : Brightness.light,
      scaffoldBackgroundColor: background,
      primaryColor: primary,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: darkMode ? Brightness.dark : Brightness.light,
        primary: primary,
        secondary: secondary,
        tertiary: accent,
        surface: surface,
        error: dangerColor,
      ),
      fontFamily: 'NotoNaskhArabic',
      appBarTheme: AppBarTheme(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: border, width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: border, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: primary, width: 2),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      textTheme: TextTheme(
        bodyLarge: TextStyle(color: text, fontSize: 16, height: 1.7),
        bodyMedium: TextStyle(color: text, fontSize: 14, height: 1.6),
        bodySmall: TextStyle(color: textSecondary, fontSize: 12),
        titleLarge: TextStyle(color: text, fontSize: 20, fontWeight: FontWeight.w800),
        titleMedium: TextStyle(color: text, fontSize: 16, fontWeight: FontWeight.w700),
        titleSmall: TextStyle(color: text, fontSize: 14, fontWeight: FontWeight.w600),
      ),
      dividerColor: border,
      iconTheme: IconThemeData(color: text),
    );
  }

  /// تدرج أساسي
  static LinearGradient gradientPrimary(Color primary, Color secondary) =>
      LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [primary, secondary],
      );

  /// ألوان مساعدة جاهزة
  static const Map<String, Color> statusColors = {
    'completed': successColor,
    'in-progress': warningColor,
    'saved': saveColor,
    'loved': loveColor,
    'danger': dangerColor,
    'info': infoColor,
  };
}
