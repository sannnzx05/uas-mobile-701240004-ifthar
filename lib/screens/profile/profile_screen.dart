import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/achievement_provider.dart';
import '../../providers/app_provider.dart';
import '../../providers/favorite_provider.dart';
import '../../providers/meal_plan_provider.dart';
import '../../providers/takjil_provider.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_theme.dart';
import '../../utils/level_helper.dart';
import '../../widgets/achievement_card.dart';
import '../../widgets/animations.dart';
import '../../widgets/app_components.dart';
import '../favorites/favorites_screen.dart';
import '../hunting/achievements_screen.dart';
import '../planner/meal_plan_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Consumer4<AppProvider, TakjilProvider, MealPlanProvider,
            FavoriteProvider>(
          builder: (
            context,
            appProvider,
            takjilProvider,
            mealPlanProvider,
            favoriteProvider,
            child,
          ) {
            final points = takjilProvider.totalPoints;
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
              color: AppColors.burgundy,
              onRefresh: () async {
                final achievementProvider = context.read<AchievementProvider>();
                await Future.wait([
                  appProvider.loadData(),
                  takjilProvider.loadTakjils(),
                  mealPlanProvider.loadMealPlans(),
                  favoriteProvider.loadFavorites(),
                  achievementProvider.loadAchievements(),
                ]);
              },
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
                children: [
                  const Text('Profile', style: AppTypography.pageTitle),
                  const SizedBox(height: 4),
                  const Text(
                    'Ringkasan perjalanan dan pencapaian Ramadan-mu.',
                    style: AppTypography.bodyMuted,
                  ),
                  const SizedBox(height: 18),
                  StaggeredReveal(
                    index: 0,
                    child: _buildProfileHeader(level, levelIndex),
                  ),
                  const SizedBox(height: 18),
                  StaggeredReveal(
                    index: 1,
                    child: _buildLevelCard(
                      points: points,
                      level: level,
                      nextTarget: nextTarget,
                      progress: progress,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const SectionHeading(
                    title: 'Statistik Ramadan',
                    subtitle: 'Ringkasan aktivitasmu dari data tersimpan',
                  ),
                  const SizedBox(height: 14),
                  StaggeredReveal(
                    index: 2,
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            icon: Icons.stars_rounded,
                            title: 'Total Poin XP',
                            value: '$points',
                            accent: AppColors.gold,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildStatCard(
                            icon: Icons.ramen_dining_rounded,
                            title: 'Takjil Dicoba',
                            value: '$triedCount',
                            accent: AppColors.olive,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  StaggeredReveal(
                    index: 3,
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            icon: Icons.wb_twilight_rounded,
                            title: 'Jadwal Sahur',
                            value: '$sahurCount',
                            accent: AppColors.burgundy,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildStatCard(
                            icon: Icons.wb_sunny_rounded,
                            title: 'Jadwal Iftar',
                            value: '$iftarCount',
                            accent: AppColors.gold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  StaggeredReveal(
                    index: 4,
                    child: _buildShortcutTiles(
                      context,
                      favoriteCount: favoriteProvider.totalFavorites,
                      totalPlans: sahurCount + iftarCount,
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
                  _buildFooter(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildProfileHeader(String level, int levelIndex) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.divider),
        boxShadow: AppColors.cardShadow,
      ),
      child: Row(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              gradient: AppColors.heroGradient,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.gold, width: 2.5),
            ),
            child: const Icon(
              Icons.person_rounded,
              size: 38,
              color: AppColors.cream,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Ramadan Food Explorer',
                  style: TextStyle(
                    color: AppColors.burgundy,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Menjelajahi Rasa, Menikmati Ramadan',
                  style: AppTypography.bodyMuted,
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4.5,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.gold.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.workspace_premium_rounded,
                        size: 14,
                        color: AppColors.burgundy,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        'Level $levelIndex • $level',
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.burgundy,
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

  Widget _buildLevelCard({
    required int points,
    required String level,
    required int nextTarget,
    required double progress,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.heroGradient,
        borderRadius: BorderRadius.circular(22),
        boxShadow: AppColors.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.auto_awesome_rounded,
                color: AppColors.gold,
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
                style: const TextStyle(
                  color: AppColors.gold,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            level,
            style: const TextStyle(
              color: AppColors.gold,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          AnimatedProgressBar(
            value: progress,
            height: 9,
            backgroundColor: Colors.white24,
            valueColor: AppColors.gold,
          ),
          const SizedBox(height: 8),
          Text(
            points >= 500
                ? 'Selamat! Kamu sudah mencapai level tertinggi.'
                : '$points dari $nextTarget poin menuju level berikutnya',
            style: TextStyle(
              color: AppColors.cream.withValues(alpha: 0.85),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String value,
    required Color accent,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.divider),
        boxShadow: AppColors.softShadow,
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
            child: Icon(icon, color: AppColors.burgundy, size: 22),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.burgundy,
              fontSize: 24,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: AppTypography.caption,
          ),
        ],
      ),
    );
  }

  Widget _buildShortcutTiles(
    BuildContext context, {
    required int favoriteCount,
    required int totalPlans,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.divider),
        boxShadow: AppColors.softShadow,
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
                color: AppColors.softPink.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.favorite_rounded,
                color: AppColors.burgundy,
                size: 20,
              ),
            ),
            title: const Text(
              'Menu Favorit',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14.5),
            ),
            subtitle: Text(
              '$favoriteCount menu tersimpan',
              style: AppTypography.caption,
            ),
            trailing: const Icon(
              Icons.chevron_right_rounded,
              color: AppColors.burgundy,
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FavoritesScreen()),
              );
            },
          ),
          const Divider(height: 1, indent: 16, endIndent: 16),
          ListTile(
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
            ),
            leading: Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: AppColors.gold.withValues(alpha: 0.22),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.calendar_month_rounded,
                color: AppColors.burgundy,
                size: 20,
              ),
            ),
            title: const Text(
              'Meal Planner',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14.5),
            ),
            subtitle: Text(
              '$totalPlans jadwal makan tercatat',
              style: AppTypography.caption,
            ),
            trailing: const Icon(
              Icons.chevron_right_rounded,
              color: AppColors.burgundy,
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

  Widget _buildFooter() {
    return const Column(
      children: [
        Divider(color: AppColors.divider),
        SizedBox(height: 12),
        Icon(
          Icons.nightlight_round,
          color: AppColors.gold,
          size: 26,
        ),
        SizedBox(height: 6),
        Text(
          'IFTHAR',
          style: TextStyle(
            color: AppColors.burgundy,
            fontSize: 16,
            fontWeight: FontWeight.w800,
            letterSpacing: 3,
          ),
        ),
        SizedBox(height: 4),
        Text(
          'A Taste of Ramadan • Version 1.0.0',
          style: AppTypography.caption,
        ),
      ],
    );
  }
}
