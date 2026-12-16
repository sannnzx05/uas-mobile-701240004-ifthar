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
import 'package:ifthar/providers/takjil_provider.dart';
import 'package:ifthar/utils/level_helper.dart';
import 'package:ifthar/widgets/bottom_navbar.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('id_ID', null);
  });

  testWidgets('IFTHAR main screen tampil dan navigasi antar tab berjalan',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => FoodProvider()),
          ChangeNotifierProvider(create: (_) => TakjilProvider()),
          ChangeNotifierProvider(create: (_) => MealPlanProvider()),
          ChangeNotifierProvider(create: (_) => AppProvider()),
          ChangeNotifierProvider(create: (_) => AchievementProvider()),
          ChangeNotifierProvider(create: (_) => FavoriteProvider()),
        ],
        child: const IftharApp(),
      ),
    );

    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(IftharApp), findsOneWidget);
    expect(find.byType(MaterialApp), findsOneWidget);
    final navbar = find.byType(IftharBottomNavbar);
    expect(navbar, findsOneWidget);
    expect(find.descendant(of: navbar, matching: find.text('Home')), findsOneWidget);
    expect(find.descendant(of: navbar, matching: find.text('Sahur')), findsOneWidget);
    expect(find.descendant(of: navbar, matching: find.text('Iftar')), findsOneWidget);
    expect(find.descendant(of: navbar, matching: find.text('Hunting')), findsOneWidget);
    expect(find.descendant(of: navbar, matching: find.text('Profile')), findsOneWidget);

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
}
