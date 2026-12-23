import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

import 'providers/achievement_provider.dart';
import 'providers/app_provider.dart';
import 'providers/favorite_provider.dart';
import 'providers/food_provider.dart';
import 'providers/meal_plan_provider.dart';
import 'providers/quest_provider.dart';
import 'providers/takjil_provider.dart';
import 'providers/theme_provider.dart';
import 'screens/splash/splash_screen.dart';
import 'utils/app_colors.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initializeDateFormatting('id_ID', null);

  if (kIsWeb) {
    databaseFactory = databaseFactoryFfiWeb;
  }

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ThemeProvider()..loadTheme(),
        ),
        ChangeNotifierProvider(
          create: (_) => AppProvider()..loadData(),
        ),
        ChangeNotifierProvider(
          create: (_) => FoodProvider()..loadFoods(),
        ),
        ChangeNotifierProvider(
          create: (_) => AchievementProvider()..loadAchievements(),
        ),
        ChangeNotifierProvider(
          create: (_) => TakjilProvider()..loadTakjils(),
        ),
        ChangeNotifierProvider(
          create: (_) => MealPlanProvider()..loadMealPlans(),
        ),
        ChangeNotifierProvider(
          create: (_) => FavoriteProvider()..loadFavorites(),
        ),
        ChangeNotifierProvider(
          create: (_) => QuestProvider()..loadQuests(),
        ),
      ],
      child: const IftharApp(),
    ),
  );
}

class IftharApp extends StatelessWidget {
  const IftharApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'IFTHAR',
          theme: themeProvider.currentTheme,
          themeAnimationDuration: const Duration(milliseconds: 350),
          themeAnimationCurve: Curves.easeOutCubic,
          home: const SplashScreen(),
        );
      },
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    color: colors.primary,
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: Icon(
                    Icons.restaurant_menu_rounded,
                    color: colors.accent,
                    size: 58,
                  ),
                ),
                const SizedBox(height: 28),
                Text(
                  'IFTHAR',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 3,
                    color: colors.primary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'A Taste of Ramadan',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: colors.textSecondary,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Menjelajahi Rasa,\nMenikmati Ramadan.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.5,
                    color: colors.textPrimary,
                  ),
                ),
                const SizedBox(height: 36),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Selamat datang di IFTHAR!'),
                        ),
                      );
                    },
                    child: const Text(
                      'Mulai Menjelajahi',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
