import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/achievement_provider.dart';
import '../../providers/app_provider.dart';
import '../../providers/favorite_provider.dart';
import '../../providers/meal_plan_provider.dart';
import '../../providers/quest_provider.dart';
import '../../providers/takjil_provider.dart';
import '../../providers/theme_provider.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_theme.dart';
import '../../utils/level_helper.dart';
import '../../widgets/achievement_card.dart';
import '../../widgets/animations.dart';
import '../../widgets/app_components.dart';
import '../../widgets/ramadan_visuals.dart';
import '../favorites/favorites_screen.dart';
import '../hunting/achievements_screen.dart';
import '../hunting/quest_screen.dart';
import '../planner/meal_plan_screen.dart';
import 'theme_settings_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Consumer6<AppProvider, TakjilProvider, MealPlanProvider,
            FavoriteProvider, QuestProvider, ThemeProvider>(
          builder: (
            context,
            appProvider,
            takjilProvider,
            mealPlanProvider,
            favoriteProvider,
            questProvider,
            themeProvider,
            child,
          ) {
            final points =
                takjilProvider.totalPoints + questProvider.totalQuestPoints;
            final triedCount = takjilProvider.triedCount;
            final level = LevelHelper.getLevel(points);
            final levelIndex = LevelHelper.getLevelIndex(points);
            final nextTarget = LevelHelper.getNextTarget(points);
            final progress = LevelHelper.getProgress(points);

            final sahurCount = mealPlanProvider.mealPlans
                .where((plan) => plan.mealType == 'sahur')
                .length;
            final iftarCount = mealPlanProvider.mealPlans
                .where((plan) => plan.mealType == 'iftar')
                .length;

            return RefreshIndicator(
              color: colors.primary,
              onRefresh: () async {
                final achievementProvider = context.read<AchievementProvider>();
                await Future.wait([
                  appProvider.loadData(),
                  takjilProvider.loadTakjils(),
                  mealPlanProvider.loadMealPlans(),
                  favoriteProvider.loadFavorites(),
                  questProvider.syncQuestProgress(),
                  achievementProvider.loadAchievements(),
                ]);
              },
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
                children: [
                  Text(
                    'Profile',
                    style:
                        AppTypography.pageTitle.copyWith(color: colors.primary),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Ringkasan perjalanan, tema, dan pencapaian Ramadan-mu.',
                    style: AppTypography.bodyMuted.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 18),
                  StaggeredReveal(
                    index: 0,
                    child: _buildProfileHeader(context, level, levelIndex),
                  ),
                  const SizedBox(height: 16),
                  StaggeredReveal(
                    index: 1,
                    child: _buildLevelCard(
                      context,
                      points: points,
                      level: level,
                      nextTarget: nextTarget,
                      progress: progress,
                    ),
                  ),
                  const SizedBox(height: 16),
                  StaggeredReveal(
                    index: 2,
                    child: _buildThemeCard(context, themeProvider),
                  ),
                  const SizedBox(height: 24),
                  const SectionHeading(
                    title: 'Statistik Ramadan',
                    subtitle: 'Ringkasan aktivitasmu dari data tersimpan',
                  ),
                  const SizedBox(height: 14),
                  StaggeredReveal(
                    index: 3,
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            context,
                            icon: Icons.stars_rounded,
                            title: 'Total Poin XP',
                            value: '$points',
                            accent: colors.accent,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildStatCard(
                            context,
                            icon: Icons.ramen_dining_rounded,
                            title: 'Takjil Dicoba',
                            value: '$triedCount',
                            accent: colors.success,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  StaggeredReveal(
                    index: 4,
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            context,
                            icon: Icons.wb_twilight_rounded,
                            title: 'Jadwal Sahur',
                            value: '$sahurCount',
                            accent: colors.primary,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildStatCard(
                            context,
                            icon: Icons.wb_sunny_rounded,
                            title: 'Jadwal Iftar',
                            value: '$iftarCount',
                            accent: colors.accent,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  StaggeredReveal(
                    index: 5,
                    child: _buildShortcutTiles(
                      context,
                      favoriteCount: favoriteProvider.totalFavorites,
                      totalPlans: sahurCount + iftarCount,
                      completedQuests: questProvider.completedQuests.length,
                      totalQuests: questProvider.quests.length,
                    ),
                  ),
                  const SizedBox(height: 26),
                  Consumer<AchievementProvider>(
                    builder: (context, achievementProvider, child) {
                      final achievements = achievementProvider.achievements;
                      final unlockedCount =
                          achievementProvider.unlockedAchievements.length;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SectionHeading(
                            title: 'Pencapaian Saya',
                            subtitle:
                                '$unlockedCount dari ${achievements.length} pencapaian terbuka',
                            actionLabel: 'Lihat Semua',
                            onActionTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const AchievementsScreen(),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 14),
                          if (achievementProvider.isLoading)
                            const AppLoadingState()
                          else if (achievementProvider.error != null)
                            AppErrorState(
                              title: 'Gagal Memuat Pencapaian',
                              message: achievementProvider.error!,
                              onRetry: achievementProvider.loadAchievements,
                            )
                          else if (achievements.isEmpty)
                            const AppEmptyState(
                              icon: Icons.emoji_events_outlined,
                              title: 'Belum Ada Pencapaian',
                              subtitle:
                                  'Pencapaian akan muncul setelah kamu menjelajahi takjil.',
                            )
                          else
                            ...achievements.take(3).map(
                                  (achievement) => AchievementCard(
                                    achievement: achievement,
                                    currentTriedCount: triedCount,
                                  ),
                                ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                  _buildFooter(context),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildProfileHeader(
    BuildContext context,
    String level,
    int levelIndex,
  ) {
    final colors = context.appColors;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colors.divider),
        boxShadow: colors.cardShadow,
      ),
      child: Row(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              gradient: colors.heroGradient,
              shape: BoxShape.circle,
              border: Border.all(color: colors.accent, width: 2.5),
            ),
            child: const Icon(
              Icons.person_rounded,
              size: 38,
              color: AppColors.white,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ramadan Food Explorer',
                  style: TextStyle(
                    color: colors.primary,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Menjelajahi Rasa, Menikmati Ramadan',
                  style: AppTypography.bodyMuted.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4.5,
                  ),
                  decoration: BoxDecoration(
                    color: colors.accent.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.workspace_premium_rounded,
                        size: 14,
                        color: colors.primary,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        'Level $levelIndex • $level',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: colors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLevelCard(
    BuildContext context, {
    required int points,
    required String level,
    required int nextTarget,
    required double progress,
  }) {
    final colors = context.appColors;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: colors.heroGradient,
        borderRadius: BorderRadius.circular(22),
        boxShadow: colors.cardShadow,
      ),
      child: Stack(
        children: [
          const Positioned.fill(
            child: RamadanBannerBackdrop(
              scene: RamadanScene.achievement,
              opacity: 0.2,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.auto_awesome_rounded,
                      color: colors.accent,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Progres Level',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    AnimatedCounter(
                      value: points,
                      suffix: ' XP',
                      style: TextStyle(
                        color: colors.accent,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  level,
                  style: TextStyle(
                    color: colors.accent,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 12),
                AnimatedProgressBar(
                  value: progress,
                  height: 9,
                  backgroundColor: Colors.white24,
                  valueColor: colors.accent,
                ),
                const SizedBox(height: 8),
                Text(
                  points >= 500
                      ? 'Selamat! Kamu sudah mencapai level tertinggi.'
                      : '$points dari $nextTarget poin menuju level berikutnya',
                  style: TextStyle(
                    color: AppColors.white.withValues(alpha: 0.85),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThemeCard(BuildContext context, ThemeProvider themeProvider) {
    final colors = context.appColors;
    final activeTheme = themeProvider.themeType;

    return PressScale(
      child: Material(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ThemeSettingsScreen()),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: colors.divider),
              boxShadow: colors.softShadow,
            ),
            child: Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    gradient: colors.heroGradient,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    Icons.palette_rounded,
                    color: colors.accent,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tema Aplikasi • ${activeTheme.displayName}',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14.5,
                          color: colors.primary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Original, Maghrib, atau Senja • Ketuk untuk ganti',
                        style: AppTypography.caption.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  color: colors.primary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String value,
    required Color accent,
  }) {
    final colors = context.appColors;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.divider),
        boxShadow: colors.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: colors.primary, size: 22),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              color: colors.primary,
              fontSize: 24,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: AppTypography.caption.copyWith(color: colors.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildShortcutTiles(
    BuildContext context, {
    required int favoriteCount,
    required int totalPlans,
    required int completedQuests,
    required int totalQuests,
  }) {
    final colors = context.appColors;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.divider),
        boxShadow: colors.softShadow,
      ),
      child: Column(
        children: [
          ListTile(
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            leading: Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: colors.accent.withValues(alpha: 0.22),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.bolt_rounded,
                color: colors.primary,
                size: 20,
              ),
            ),
            title: const Text(
              'Quest & Tantangan Ramadan',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14.5),
            ),
            subtitle: Text(
              '$completedQuests dari $totalQuests misi selesai',
              style: AppTypography.caption.copyWith(
                color: colors.textSecondary,
              ),
            ),
            trailing: Icon(
              Icons.chevron_right_rounded,
              color: colors.primary,
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const QuestScreen()),
              );
            },
          ),
          Divider(height: 1, indent: 16, endIndent: 16, color: colors.divider),
          ListTile(
            leading: Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: colors.softAccent.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.favorite_rounded,
                color: colors.primary,
                size: 20,
              ),
            ),
            title: const Text(
              'Menu Favorit',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14.5),
            ),
            subtitle: Text(
              '$favoriteCount menu tersimpan',
              style: AppTypography.caption.copyWith(
                color: colors.textSecondary,
              ),
            ),
            trailing: Icon(
              Icons.chevron_right_rounded,
              color: colors.primary,
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FavoritesScreen()),
              );
            },
          ),
          Divider(height: 1, indent: 16, endIndent: 16, color: colors.divider),
          ListTile(
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
            ),
            leading: Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: colors.success.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.calendar_month_rounded,
                color: colors.primary,
                size: 20,
              ),
            ),
            title: const Text(
              'Meal Planner',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14.5),
            ),
            subtitle: Text(
              '$totalPlans jadwal makan tercatat',
              style: AppTypography.caption.copyWith(
                color: colors.textSecondary,
              ),
            ),
            trailing: Icon(
              Icons.chevron_right_rounded,
              color: colors.primary,
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MealPlanScreen()),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    final colors = context.appColors;

    return Column(
      children: [
        Divider(color: colors.divider),
        const SizedBox(height: 12),
        Icon(
          Icons.nightlight_round,
          color: colors.accent,
          size: 26,
        ),
        const SizedBox(height: 6),
        Text(
          'IFTHAR',
          style: TextStyle(
            color: colors.primary,
            fontSize: 16,
            fontWeight: FontWeight.w800,
            letterSpacing: 3,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'A Taste of Ramadan • Version 1.0.0',
          style: AppTypography.caption.copyWith(color: colors.textSecondary),
        ),
      ],
    );
  }
}
