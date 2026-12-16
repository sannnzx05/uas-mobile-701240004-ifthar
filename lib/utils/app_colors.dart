import 'package:flutter/material.dart';

enum AppThemeType {
  original,
  maghrib,
  senja,
}

extension AppThemeTypeX on AppThemeType {
  String get storageKey {
    switch (this) {
      case AppThemeType.original:
        return 'original';
      case AppThemeType.maghrib:
        return 'maghrib';
      case AppThemeType.senja:
        return 'senja';
    }
  }

  String get displayName {
    switch (this) {
      case AppThemeType.original:
        return 'Original';
      case AppThemeType.maghrib:
        return 'Maghrib';
      case AppThemeType.senja:
        return 'Senja';
    }
  }

  String get subtitle {
    switch (this) {
      case AppThemeType.original:
        return 'Burgundy & Cream klasik IFTHAR';
      case AppThemeType.maghrib:
        return 'Langit malam & cahaya keemasan';
      case AppThemeType.senja:
        return 'Hangatnya matahari terbenam';
    }
  }

  static AppThemeType fromKey(String? key) {
    switch (key) {
      case 'maghrib':
        return AppThemeType.maghrib;
      case 'senja':
        return AppThemeType.senja;
      case 'original':
      default:
        return AppThemeType.original;
    }
  }
}

class AppColors {
  AppColors._();

  // Original IFTHAR Palette
  static const Color burgundy = Color(0xFF4B2029);
  static const Color burgundyDark = Color(0xFF35151D);
  static const Color cream = Color(0xFFF8F1E7);
  static const Color gold = Color(0xFFD6AE65);
  static const Color softPink = Color(0xFFE9C9C5);
  static const Color olive = Color(0xFF6F8A68);
  static const Color textPrimary = Color(0xFF352629);
  static const Color textSecondary = Color(0xFF827477);
  static const Color white = Color(0xFFFFFFFF);
  static const Color error = Color(0xFFBA1A1A);
  static const Color divider = Color(0xFFE9DDDA);

  // Maghrib Palette
  static const Color maghribDeepNight = Color(0xFF24233F);
  static const Color maghribMidnightPurple = Color(0xFF38345E);
  static const Color maghribSunsetOrange = Color(0xFFE58A54);
  static const Color maghribWarmGold = Color(0xFFE8BE70);
  static const Color maghribSoftCream = Color(0xFFFFF1D8);
  static const Color maghribMutedLavender = Color(0xFFAAA5C8);

  // Senja Palette
  static const Color senjaSunsetOrange = Color(0xFFD9784B);
  static const Color senjaTerracotta = Color(0xFFA94F3B);
  static const Color senjaDustyRose = Color(0xFFD99A89);
  static const Color senjaWarmBeige = Color(0xFFF5E2C8);
  static const Color senjaGoldenYellow = Color(0xFFE9B85D);
  static const Color senjaDeepBrown = Color(0xFF51342F);

  static const LinearGradient heroGradient = LinearGradient(
    colors: [burgundy, burgundyDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient goldAccentGradient = LinearGradient(
    colors: [Color(0xFFE3C07D), gold],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static List<BoxShadow> get cardShadow => [
        BoxShadow(
          color: burgundy.withValues(alpha: 0.06),
          blurRadius: 16,
          offset: const Offset(0, 6),
        ),
      ];

  static List<BoxShadow> get softShadow => [
        BoxShadow(
          color: burgundy.withValues(alpha: 0.04),
          blurRadius: 10,
          offset: const Offset(0, 3),
        ),
      ];
}

class AppThemeColors extends ThemeExtension<AppThemeColors> {
  final AppThemeType themeType;
  final Color primary;
  final Color primaryDark;
  final Color background;
  final Color surface;
  final Color accent;
  final Color secondaryAccent;
  final Color softAccent;
  final Color success;
  final Color textPrimary;
  final Color textSecondary;
  final Color divider;
  final Color error;
  final Color onPrimary;

  const AppThemeColors({
    required this.themeType,
    required this.primary,
    required this.primaryDark,
    required this.background,
    required this.surface,
    required this.accent,
    required this.secondaryAccent,
    required this.softAccent,
    required this.success,
    required this.textPrimary,
    required this.textSecondary,
    required this.divider,
    required this.error,
    this.onPrimary = AppColors.white,
  });

  LinearGradient get heroGradient => LinearGradient(
        colors: [primary, primaryDark],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );

  LinearGradient get accentGradient => LinearGradient(
        colors: [accent, secondaryAccent],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );

  List<BoxShadow> get cardShadow => [
        BoxShadow(
          color: primaryDark.withValues(alpha: 0.08),
          blurRadius: 16,
          offset: const Offset(0, 6),
        ),
      ];

  List<BoxShadow> get softShadow => [
        BoxShadow(
          color: primaryDark.withValues(alpha: 0.045),
          blurRadius: 10,
          offset: const Offset(0, 3),
        ),
      ];

  static const AppThemeColors original = AppThemeColors(
    themeType: AppThemeType.original,
    primary: AppColors.burgundy,
    primaryDark: AppColors.burgundyDark,
    background: AppColors.cream,
    surface: AppColors.white,
    accent: AppColors.gold,
    secondaryAccent: Color(0xFFE3C07D),
    softAccent: AppColors.softPink,
    success: AppColors.olive,
    textPrimary: AppColors.textPrimary,
    textSecondary: AppColors.textSecondary,
    divider: AppColors.divider,
    error: AppColors.error,
  );

  static const AppThemeColors maghrib = AppThemeColors(
    themeType: AppThemeType.maghrib,
    primary: AppColors.maghribMidnightPurple,
    primaryDark: AppColors.maghribDeepNight,
    background: AppColors.maghribSoftCream,
    surface: AppColors.white,
    accent: AppColors.maghribWarmGold,
    secondaryAccent: AppColors.maghribSunsetOrange,
    softAccent: AppColors.maghribMutedLavender,
    success: AppColors.olive,
    textPrimary: AppColors.maghribDeepNight,
    textSecondary: Color(0xFF5F5B7D),
    divider: Color(0xFFE7DBC6),
    error: AppColors.error,
  );

  static const AppThemeColors senja = AppThemeColors(
    themeType: AppThemeType.senja,
    primary: AppColors.senjaTerracotta,
    primaryDark: AppColors.senjaDeepBrown,
    background: AppColors.senjaWarmBeige,
    surface: Color(0xFFFFFBF6),
    accent: AppColors.senjaGoldenYellow,
    secondaryAccent: AppColors.senjaSunsetOrange,
    softAccent: AppColors.senjaDustyRose,
    success: AppColors.olive,
    textPrimary: AppColors.senjaDeepBrown,
    textSecondary: Color(0xFF84635C),
    divider: Color(0xFFE4CCB3),
    error: AppColors.error,
  );

  static AppThemeColors forType(AppThemeType type) {
    switch (type) {
      case AppThemeType.original:
        return original;
      case AppThemeType.maghrib:
        return maghrib;
      case AppThemeType.senja:
        return senja;
    }
  }

  @override
  AppThemeColors copyWith({
    AppThemeType? themeType,
    Color? primary,
    Color? primaryDark,
    Color? background,
    Color? surface,
    Color? accent,
    Color? secondaryAccent,
    Color? softAccent,
    Color? success,
    Color? textPrimary,
    Color? textSecondary,
    Color? divider,
    Color? error,
    Color? onPrimary,
  }) {
    return AppThemeColors(
      themeType: themeType ?? this.themeType,
      primary: primary ?? this.primary,
      primaryDark: primaryDark ?? this.primaryDark,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      accent: accent ?? this.accent,
      secondaryAccent: secondaryAccent ?? this.secondaryAccent,
      softAccent: softAccent ?? this.softAccent,
      success: success ?? this.success,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      divider: divider ?? this.divider,
      error: error ?? this.error,
      onPrimary: onPrimary ?? this.onPrimary,
    );
  }

  @override
  AppThemeColors lerp(ThemeExtension<AppThemeColors>? other, double t) {
    if (other is! AppThemeColors) return this;
    return AppThemeColors(
      themeType: t < 0.5 ? themeType : other.themeType,
      primary: Color.lerp(primary, other.primary, t) ?? primary,
      primaryDark: Color.lerp(primaryDark, other.primaryDark, t) ?? primaryDark,
      background: Color.lerp(background, other.background, t) ?? background,
      surface: Color.lerp(surface, other.surface, t) ?? surface,
      accent: Color.lerp(accent, other.accent, t) ?? accent,
      secondaryAccent:
          Color.lerp(secondaryAccent, other.secondaryAccent, t) ??
              secondaryAccent,
      softAccent: Color.lerp(softAccent, other.softAccent, t) ?? softAccent,
      success: Color.lerp(success, other.success, t) ?? success,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t) ?? textPrimary,
      textSecondary:
          Color.lerp(textSecondary, other.textSecondary, t) ?? textSecondary,
      divider: Color.lerp(divider, other.divider, t) ?? divider,
      error: Color.lerp(error, other.error, t) ?? error,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t) ?? onPrimary,
    );
  }
}

extension AppColorsContextX on BuildContext {
  AppThemeColors get appColors =>
      Theme.of(this).extension<AppThemeColors>() ?? AppThemeColors.original;
}
