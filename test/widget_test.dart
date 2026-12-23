import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';

import 'package:ifthar/main.dart';
import 'package:ifthar/providers/achievement_provider.dart';
import 'package:ifthar/providers/app_provider.dart';
import 'package:ifthar/providers/favorite_provider.dart';
import 'package:ifthar/providers/food_provider.dart';
import 'package:ifthar/providers/meal_plan_provider.dart';
import 'package:ifthar/providers/quest_provider.dart';
import 'package:ifthar/providers/takjil_provider.dart';
import 'package:ifthar/providers/theme_provider.dart';
import 'package:ifthar/screens/splash/splash_screen.dart';
import 'package:ifthar/services/seed_data.dart';
import 'package:ifthar/utils/app_colors.dart';
import 'package:ifthar/utils/level_helper.dart';
import 'package:ifthar/widgets/bottom_navbar.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('id_ID', null);
  });

  testWidgets(
      'SplashScreen tampil saat awal dibuka lalu transisi ke MainScreen dan navigasi berjalan',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ThemeProvider()),
          ChangeNotifierProvider(create: (_) => FoodProvider()),
          ChangeNotifierProvider(create: (_) => TakjilProvider()),
          ChangeNotifierProvider(create: (_) => MealPlanProvider()),
          ChangeNotifierProvider(create: (_) => AppProvider()),
          ChangeNotifierProvider(create: (_) => AchievementProvider()),
          ChangeNotifierProvider(create: (_) => FavoriteProvider()),
          ChangeNotifierProvider(create: (_) => QuestProvider()),
        ],
        child: const IftharApp(),
      ),
    );

    // Tahap awal: SplashScreen tampil dengan branding IFTHAR
    await tester.pump(const Duration(milliseconds: 2400));
    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.text('IFTHAR'), findsOneWidget);
    expect(find.text('Make Your Ramadan More Meaningful'), findsOneWidget);

    // Selesaikan durasi splash (3100ms total) + fade transition (520ms)
    await tester.pump(const Duration(milliseconds: 800));
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.byType(SplashScreen), findsNothing);
    expect(find.byType(IftharApp), findsOneWidget);
    expect(find.byType(MaterialApp), findsOneWidget);
    final navbar = find.byType(IftharBottomNavbar);
    expect(navbar, findsOneWidget);
    expect(
      find.descendant(of: navbar, matching: find.text('Home')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: navbar, matching: find.text('Sahur')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: navbar, matching: find.text('Iftar')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: navbar, matching: find.text('Hunting')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: navbar, matching: find.text('Profile')),
      findsOneWidget,
    );

    await tester.tap(find.descendant(of: navbar, matching: find.text('Profile')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Ramadan Food Explorer'), findsOneWidget);
  });

  test('LevelHelper menghitung level dan target dengan benar', () {
    expect(LevelHelper.getLevel(0), 'Takjil Beginner');
    expect(LevelHelper.getLevel(50), 'Snack Explorer');
    expect(LevelHelper.getLevel(150), 'Takjil Hunter');
    expect(LevelHelper.getLevel(300), 'Culinary Adventurer');
    expect(LevelHelper.getLevel(500), 'Ramadan Food Master');
    expect(LevelHelper.getProgress(25), 0.5);
    expect(LevelHelper.getProgress(500), 1.0);
  });

  test('SeedData memiliki minimal 20 Sahur, 20 Iftar, dan 20 Takjil unik', () {
    expect(SeedData.sahurFoods.length, greaterThanOrEqualTo(20));
    expect(SeedData.iftarFoods.length, greaterThanOrEqualTo(20));
    expect(SeedData.takjils.length, greaterThanOrEqualTo(20));

    final allImages = [
      ...SeedData.sahurFoods.map((e) => e['image'] as String),
      ...SeedData.iftarFoods.map((e) => e['image'] as String),
      ...SeedData.takjils.map((e) => e['image'] as String),
    ];
    expect(allImages.every((img) => img.isNotEmpty), isTrue);
    expect(allImages.toSet().length, allImages.length);
  });

  test('ThemeProvider mengganti tema antara Original, Maghrib, dan Senja', () async {
    final provider = ThemeProvider();
    expect(provider.themeType, AppThemeType.original);

    await provider.setTheme(AppThemeType.maghrib);
    expect(provider.themeType, AppThemeType.maghrib);
    expect(provider.colors.primary, AppColors.maghribMidnightPurple);

    await provider.setTheme(AppThemeType.senja);
    expect(provider.themeType, AppThemeType.senja);
    expect(provider.colors.primary, AppColors.senjaTerracotta);
  });
}
