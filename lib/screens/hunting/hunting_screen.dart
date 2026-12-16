import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/takjil.dart';
import '../../providers/achievement_provider.dart';
import '../../providers/takjil_provider.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_theme.dart';
import '../../utils/level_helper.dart';
import '../../widgets/achievement_card.dart';
import '../../widgets/animations.dart';
import '../../widgets/app_components.dart';
import '../../widgets/takjil_card.dart';
import '../takjil/takjil_detail_screen.dart';
import 'achievements_screen.dart';

class HuntingScreen extends StatefulWidget {
  const HuntingScreen({super.key});

  @override
  State<HuntingScreen> createState() => _HuntingScreenState();
}

class _HuntingScreenState extends State<HuntingScreen> {
  String _selectedCategory = 'Semua';

  void _openTakjilDetail(BuildContext context, Takjil takjil) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TakjilDetailScreen(takjil: takjil),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Consumer2<TakjilProvider, AchievementProvider>(
          builder: (context, takjilProvider, achievementProvider, child) {
            if (takjilProvider.isLoading || achievementProvider.isLoading) {
              return const AppLoadingState(
                message: 'Menyiapkan petualangan takjil...',
              );
            }

            if (takjilProvider.error != null &&
                takjilProvider.takjils.isEmpty) {
              return AppErrorState(
                title: 'Gagal Memuat Takjil',
                message: takjilProvider.error ?? 'Terjadi kesalahan.',
                onRetry: () async {
                  await Future.wait([
                    takjilProvider.loadTakjils(),
                    achievementProvider.loadAchievements(),
                  ]);
                },
              );
            }

            if (takjilProvider.takjils.isEmpty) {
              return const Padding(
                padding: EdgeInsets.all(24),
                child: Center(
                  child: AppEmptyState(
                    icon: Icons.ramen_dining_rounded,
                    title: 'Belum Ada Data Takjil',
                    subtitle:
                        'Daftar takjil yang bisa kamu jelajahi akan muncul di sini.',
                  ),
                ),
              );
            }

            final points = takjilProvider.totalPoints;
            final nextTarget = LevelHelper.getNextTarget(points);
            final progress = LevelHelper.getProgress(points);
            final level = LevelHelper.getLevel(points);
            final levelIndex = LevelHelper.getLevelIndex(points);

            final categories = [
              'Semua',
              ...takjilProvider.takjils.map((t) => t.category).toSet(),
            ];

            final activeCategory =
                categories.contains(_selectedCategory) ? _selectedCategory : 'Semua';

            final filteredTakjils = activeCategory == 'Semua'
                ? takjilProvider.takjils
                : takjilProvider.takjils
                    .where((t) => t.category == activeCategory)
                    .toList();

            return RefreshIndicator(
              color: AppColors.burgundy,
              onRefresh: () async {
                await Future.wait([
                  takjilProvider.loadTakjils(),
                  achievementProvider.loadAchievements(),
                ]);
              },
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
                children: [
                  _buildHeader(context, achievementProvider),
                  const SizedBox(height: 18),
                  StaggeredReveal(
                    index: 0,
                    child: _buildProgressCard(
                      points: points,
                      triedCount: takjilProvider.triedCount,
                      totalTakjil: takjilProvider.takjils.length,
                      level: level,
                      levelIndex: levelIndex,
                      progress: progress,
                      nextTarget: nextTarget,
                    ),
                  ),
                  const SizedBox(height: 24),
                  SectionHeading(
                    title: 'Daftar Takjil',
                    subtitle: 'Tandai takjil yang sudah dicoba untuk kumpulkan XP',
                  ),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: categories.map((category) {
                        final selected = category == activeCategory;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: PressScale(
                            child: ChoiceChip(
                              label: Text(category),
                              selected: selected,
                              onSelected: (_) {
                                setState(() => _selectedCategory = category);
                              },
                              labelStyle: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: selected
                                    ? AppColors.white
                                    : AppColors.burgundy,
                              ),
                              selectedColor: AppColors.burgundy,
                              backgroundColor: AppColors.white,
                              side: BorderSide(
                                color: selected
                                    ? AppColors.burgundy
                                    : AppColors.divider,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              showCheckmark: false,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 14),
                  ...filteredTakjils.asMap().entries.map((entry) {
                    final takjil = entry.value;
                    final isTried = takjil.id != null &&
                        takjilProvider.triedTakjilIds.contains(takjil.id);

                    return StaggeredReveal(
                      index: entry.key + 1,
                      child: TakjilCard(
                        takjil: takjil,
                        isTried: isTried,
                        onTap: () => _openTakjilDetail(context, takjil),
                      ),
                    );
                  }),
                  const SizedBox(height: 16),
                  _buildAchievementSection(
                    context,
                    achievementProvider,
                    takjilProvider.triedCount,
                  ),
                  const SizedBox(height: 14),
                  _buildMotivationCard(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    AchievementProvider achievementProvider,
  ) {
    final unlocked = achievementProvider.unlockedAchievements.length;
    final total = achievementProvider.achievements.length;

    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Takjil Hunting',
                style: AppTypography.pageTitle,
              ),
              SizedBox(height: 4),
              Text(
                'Berburu takjil favorit dan naikkan level Ramadan-mu.',
                style: AppTypography.bodyMuted,
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        PressScale(
          child: Material(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AchievementsScreen(),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.divider),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.emoji_events_rounded,
                      color: AppColors.gold,
                      size: 20,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '$unlocked/$total',
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: AppColors.burgundy,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProgressCard({
    required int points,
    required int triedCount,
    required int totalTakjil,
    required String level,
    required int levelIndex,
    required double progress,
    required int nextTarget,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.heroGradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: AppColors.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.gold.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppColors.gold.withValues(alpha: 0.45),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.workspace_premium_rounded,
                      color: AppColors.gold,
                      size: 16,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      'Level $levelIndex • $level',
                      style: const TextStyle(
                        color: AppColors.gold,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '$triedCount / $totalTakjil dicoba',
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              AnimatedCounter(
                value: points,
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 38,
                  fontWeight: FontWeight.w800,
                  height: 1,
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(bottom: 4, left: 6),
                child: Text(
                  'POIN XP',
                  style: TextStyle(
                    color: AppColors.gold,
                    fontWeight: FontWeight.w800,
                    fontSize: 12.5,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          AnimatedProgressBar(
            value: progress,
            height: 10,
            backgroundColor: Colors.white24,
            valueColor: AppColors.gold,
          ),
          const SizedBox(height: 9),
          Text(
            points >= 500
                ? 'Level tertinggi berhasil dicapai! Keren!'
                : '$points / $nextTarget poin menuju level berikutnya',
            style: TextStyle(
              color: AppColors.cream.withValues(alpha: 0.85),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementSection(
    BuildContext context,
    AchievementProvider provider,
    int triedCount,
  ) {
    final achievements = provider.achievements;
    final unlockedCount = provider.unlockedAchievements.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(
          title: 'Pencapaianmu',
          subtitle: '$unlockedCount dari ${achievements.length} badge terbuka',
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
        if (achievements.isEmpty)
          const AppEmptyState(
            icon: Icons.emoji_events_outlined,
            title: 'Belum Ada Pencapaian',
            subtitle: 'Pencapaian akan muncul setelah data dimuat.',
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
  }

  Widget _buildMotivationCard() {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: AppColors.softPink.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.softPink.withValues(alpha: 0.8),
        ),
      ),
      child: const Row(
        children: [
          Icon(
            Icons.auto_awesome_rounded,
            color: AppColors.burgundy,
            size: 24,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Setiap takjil punya cerita. Terus jelajahi rasa dan kumpulkan semua badge spesial Ramadan!',
              style: TextStyle(
                color: AppColors.burgundy,
                fontSize: 12.5,
                height: 1.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
