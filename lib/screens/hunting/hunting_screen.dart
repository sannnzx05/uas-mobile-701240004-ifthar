import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/takjil.dart';
import '../../providers/achievement_provider.dart';
import '../../providers/quest_provider.dart';
import '../../providers/takjil_provider.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_theme.dart';
import '../../utils/level_helper.dart';
import '../../widgets/achievement_card.dart';
import '../../widgets/animations.dart';
import '../../widgets/app_components.dart';
import '../../widgets/ramadan_visuals.dart';
import '../../widgets/takjil_card.dart';
import '../takjil/takjil_detail_screen.dart';
import 'achievements_screen.dart';
import 'quest_screen.dart';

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
    final colors = context.appColors;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Consumer3<TakjilProvider, AchievementProvider, QuestProvider>(
          builder: (
            context,
            takjilProvider,
            achievementProvider,
            questProvider,
            child,
          ) {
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
                    questProvider.syncQuestProgress(),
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

            final points =
                takjilProvider.totalPoints + questProvider.totalQuestPoints;
            final nextTarget = LevelHelper.getNextTarget(points);
            final progress = LevelHelper.getProgress(points);
            final level = LevelHelper.getLevel(points);
            final levelIndex = LevelHelper.getLevelIndex(points);

            final categories = [
              'Semua',
              ...takjilProvider.takjils.map((t) => t.category).toSet(),
            ];

            final activeCategory = categories.contains(_selectedCategory)
                ? _selectedCategory
                : 'Semua';

            final filteredTakjils = activeCategory == 'Semua'
                ? takjilProvider.takjils
                : takjilProvider.takjils
                    .where((t) => t.category == activeCategory)
                    .toList();

            return RefreshIndicator(
              color: colors.primary,
              onRefresh: () async {
                await Future.wait([
                  takjilProvider.loadTakjils(),
                  achievementProvider.loadAchievements(),
                  questProvider.syncQuestProgress(),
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
                      context,
                      points: points,
                      triedCount: takjilProvider.triedCount,
                      totalTakjil: takjilProvider.takjils.length,
                      level: level,
                      levelIndex: levelIndex,
                      progress: progress,
                      nextTarget: nextTarget,
                    ),
                  ),
                  const SizedBox(height: 14),
                  StaggeredReveal(
                    index: 1,
                    child: _buildQuestShortcutCard(context, questProvider),
                  ),
                  const SizedBox(height: 24),
                  const SectionHeading(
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
                                    ? colors.onPrimary
                                    : colors.primary,
                              ),
                              selectedColor: colors.primary,
                              backgroundColor: colors.surface,
                              side: BorderSide(
                                color:
                                    selected ? colors.primary : colors.divider,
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
                  _buildMotivationCard(context),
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
    final colors = context.appColors;
    final unlocked = achievementProvider.unlockedAchievements.length;
    final total = achievementProvider.achievements.length;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Takjil Hunting',
                style: AppTypography.pageTitle.copyWith(color: colors.primary),
              ),
              const SizedBox(height: 4),
              Text(
                'Berburu takjil favorit dan naikkan level Ramadan-mu.',
                style: AppTypography.bodyMuted.copyWith(
                  color: colors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        PressScale(
          child: Material(
            color: colors.surface,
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
                  border: Border.all(color: colors.divider),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.emoji_events_rounded,
                      color: colors.accent,
                      size: 20,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '$unlocked/$total',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: colors.primary,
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

  Widget _buildProgressCard(
    BuildContext context, {
    required int points,
    required int triedCount,
    required int totalTakjil,
    required String level,
    required int levelIndex,
    required double progress,
    required int nextTarget,
  }) {
    final colors = context.appColors;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: colors.heroGradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: colors.cardShadow,
      ),
      child: Stack(
        children: [
          const Positioned.fill(
            child: RamadanBannerBackdrop(
              scene: RamadanScene.hunting,
              opacity: 0.22,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: colors.accent.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: colors.accent.withValues(alpha: 0.45),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.workspace_premium_rounded,
                            color: colors.accent,
                            size: 16,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            'Level $levelIndex • $level',
                            style: TextStyle(
                              color: colors.accent,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.white.withValues(alpha: 0.14),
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
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4, left: 6),
                      child: Text(
                        'POIN XP',
                        style: TextStyle(
                          color: colors.accent,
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
                  valueColor: colors.accent,
                ),
                const SizedBox(height: 9),
                Text(
                  points >= 500
                      ? 'Level tertinggi berhasil dicapai! Keren!'
                      : '$points / $nextTarget poin menuju level berikutnya',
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

  Widget _buildQuestShortcutCard(
    BuildContext context,
    QuestProvider questProvider,
  ) {
    final colors = context.appColors;
    final completed = questProvider.completedQuests.length;
    final total = questProvider.quests.length;

    return PressScale(
      child: Material(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const QuestScreen()),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: colors.divider),
              boxShadow: colors.softShadow,
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: colors.accent.withValues(alpha: 0.22),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    Icons.bolt_rounded,
                    color: colors.primary,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Daily, Weekly & Ramadan Quest',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                          color: colors.primary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$completed dari $total quest selesai • +${questProvider.totalQuestPoints} XP diraih',
                        style: AppTypography.caption.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 15,
                  color: colors.primary,
                ),
              ],
            ),
          ),
        ),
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

  Widget _buildMotivationCard(BuildContext context) {
    final colors = context.appColors;
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: colors.softAccent.withValues(alpha: 0.38),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: colors.softAccent.withValues(alpha: 0.75),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.auto_awesome_rounded,
            color: colors.primary,
            size: 24,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Setiap takjil punya cerita. Terus jelajahi rasa dan kumpulkan semua badge spesial Ramadan!',
              style: TextStyle(
                color: colors.primary,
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
