import 'package:flutter/material.dart';

class AppTheme {
  // 1️⃣ PRIMARY COLORS (Brand)
  static const Color primary = Color(0xFF22C55E);           // Fresh Health Green
  static const Color primaryDark = Color(0xFF16A34A);       // Deep Health Green
  static const Color secondary = Color(0xFF3B82F6);         // Calm Blue
  static const Color accent = Color(0xFF2DD4BF);            // Mint
  
  // Legacy naming for compatibility
  static const Color primaryGreen = primary;
  static const Color neonGreen = primary;
  static const Color darkGreen = primaryDark;
  
  // 2️⃣ BACKGROUND COLORS
  static const Color backgroundColor = Color(0xFFFFFFFF);   // Pure White
  static const Color cardBackground = Color(0xFFFFFFFF);    // Card Background
  static const Color secondaryBackground = Color(0xFFF8FAFC); // Very light gray
  static const Color divider = Color(0xFFE2E8F0);
  
  // 3️⃣ TEXT COLORS
  static const Color textPrimary = Color(0xFF0F172A);       // Primary Text
  static const Color textSecondary = Color(0xFF475569);     // Secondary Text
  static const Color textTertiary = Color(0xFF94A3B8);      // Tertiary Text
  static const Color textDisabled = Color(0xFFCBD5E1);      // Disabled
  
  // 4️⃣ METRIC COLORS (Semantic)
  static const Color caloriesColor = Color(0xFFF97316);     // Orange
  static const Color stepsColor = Color(0xFF22C55E);        // Green
  static const Color sleepColor = Color(0xFF6366F1);        // Indigo
  static const Color weightColor = Color(0xFF06B6D4);       // Cyan
  static const Color workoutColor = Color(0xFFEC4899);      // Pink
  static const Color waterColor = Color(0xFF0EA5E9);        // Blue
  
  // 5️⃣ STATUS COLORS
  static const Color successColor = Color(0xFF22C55E);
  static const Color warningColor = Color(0xFFF59E0B);
  static const Color errorColor = Color(0xFFEF4444);
  static const Color infoColor = Color(0xFF3B82F6);
  static const Color errorRed = errorColor;
  
  // 6️⃣ PREMIUM COLORS
  static const Color premiumGold = Color(0xFFFACC15);
  static const Color premiumOrange = Color(0xFFF59E0B);
  
  // 7️⃣ CHART COLORS
  static const Color chartWeight = Color(0xFF3B82F6);
  static const Color chartCalories = Color(0xFFF97316);
  static const Color chartSleep = Color(0xFF6366F1);
  static const Color chartSteps = Color(0xFF22C55E);
  static const Color chartGrid = Color(0xFFE2E8F0);
  
  // GRADIENTS
  static const LinearGradient greenGradient = LinearGradient(
    colors: [primary, primaryDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Background is now solid white - no gradient
  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [backgroundColor, backgroundColor],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  
  static const LinearGradient cardGradient = LinearGradient(
    colors: [cardBackground, cardBackground],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient premiumGradient = LinearGradient(
    colors: [premiumOrange, premiumGold],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // TEXT STYLES
  static const TextStyle heading1 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: textPrimary,
    letterSpacing: -0.5,
  );
  
  static const TextStyle heading2 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: textPrimary,
    letterSpacing: -0.5,
  );
  
  static const TextStyle heading3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: textPrimary,
  );
  
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    color: textPrimary,
  );
  
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    color: textSecondary,
  );
  
  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    color: textSecondary,
  );

  // THEME DATA
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: primary,
    scaffoldBackgroundColor: backgroundColor,
    colorScheme: const ColorScheme.light(
      primary: primary,
      secondary: secondary,
      tertiary: accent,
      background: backgroundColor,
      surface: cardBackground,
      error: errorColor,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onBackground: textPrimary,
      onSurface: textPrimary,
      onError: Colors.white,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      iconTheme: IconThemeData(color: textPrimary),
      titleTextStyle: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: textPrimary,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        elevation: 0,
        shadowColor: primary.withOpacity(0.3),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: secondaryBackground,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: primary, width: 2),
      ),
      hintStyle: const TextStyle(color: textSecondary),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    ),
    cardTheme: CardThemeData(
      color: cardBackground,
      elevation: 0,
      shadowColor: Colors.black.withOpacity(0.05),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    dividerTheme: const DividerThemeData(
      color: divider,
      thickness: 1,
    ),
  );
  
  // Legacy dark theme reference (kept for compatibility)
  static ThemeData darkTheme = lightTheme;
  
  // BORDER RADIUS
  static const BorderRadius borderRadius12 = BorderRadius.all(Radius.circular(12));
  static const BorderRadius borderRadius16 = BorderRadius.all(Radius.circular(16));
  static const BorderRadius borderRadius20 = BorderRadius.all(Radius.circular(20));
  static const BorderRadius borderRadius24 = BorderRadius.all(Radius.circular(24));
  
  // SHADOWS
  static List<BoxShadow> softShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.05),
      blurRadius: 10,
      offset: const Offset(0, 2),
    ),
  ];
  
  static List<BoxShadow> mediumShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.08),
      blurRadius: 20,
      offset: const Offset(0, 4),
    ),
  ];
}
