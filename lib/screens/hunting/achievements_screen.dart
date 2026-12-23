import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/achievement_provider.dart';
import '../../providers/takjil_provider.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_theme.dart';
import '../../widgets/achievement_card.dart';
import '../../widgets/animations.dart';
import '../../widgets/app_components.dart';
import '../../widgets/ramadan_visuals.dart';

class AchievementsScreen extends StatefulWidget {
  const AchievementsScreen({super.key});

  @override
  State<AchievementsScreen> createState() => _AchievementsScreenState();
}

class _AchievementsScreenState extends State<AchievementsScreen> {
  String _filter = 'semua';

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: const Text('Pencapaian & Badge'),
      ),
      body: Consumer2<AchievementProvider, TakjilProvider>(
        builder: (context, achievementProvider, takjilProvider, child) {
          if (achievementProvider.isLoading) {
            return const AppLoadingState(message: 'Memuat pencapaian...');
          }

          if (achievementProvider.error != null &&
              achievementProvider.achievements.isEmpty) {
            return AppErrorState(
              title: 'Gagal Memuat Pencapaian',
              message: achievementProvider.error!,
              onRetry: achievementProvider.loadAchievements,
            );
          }

          final all = achievementProvider.achievements;
          final unlocked = achievementProvider.unlockedAchievements;
          final locked = achievementProvider.lockedAchievements;
          final progress =
              all.isEmpty ? 0.0 : (unlocked.length / all.length).clamp(0.0, 1.0);

          final displayed = switch (_filter) {
            'terbuka' => unlocked,
            'terkunci' => locked,
            _ => all,
          };

          return RefreshIndicator(
            color: colors.primary,
            onRefresh: achievementProvider.loadAchievements,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
              children: [
                _buildSummaryHero(
                  colors,
                  unlockedCount: unlocked.length,
                  totalCount: all.length,
                  progress: progress,
                ),
                const SizedBox(height: 18),
                _buildFilterRow(
                  colors,
                  allCount: all.length,
                  unlockedCount: unlocked.length,
                  lockedCount: locked.length,
                ),
                const SizedBox(height: 16),
                if (displayed.isEmpty)
                  AppEmptyState(
                    icon: Icons.emoji_events_outlined,
                    title: _filter == 'terbuka'
                        ? 'Belum Ada Badge Terbuka'
                        : 'Semua Badge Sudah Terbuka!',
                    subtitle: _filter == 'terbuka'
                        ? 'Coba berbagai takjil di Takjil Hunting untuk membuka badge pertamamu.'
                        : 'Luar biasa! Kamu telah mengumpulkan seluruh badge IFTHAR.',
                  )
                else
                  ...displayed.asMap().entries.map(
                        (entry) => StaggeredReveal(
                          index: entry.key,
                          child: AchievementCard(
                            achievement: entry.value,
                            currentTriedCount: takjilProvider.triedCount,
                          ),
                        ),
                      ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSummaryHero(
    AppThemeColors colors, {
    required int unlockedCount,
    required int totalCount,
    required double progress,
  }) {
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
              scene: RamadanScene.achievement,
              opacity: 0.25,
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
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        gradient: colors.accentGradient,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        Icons.emoji_events_rounded,
                        color: colors.primaryDark,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Koleksi Badge Ramadan',
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            '$unlockedCount dari $totalCount pencapaian terbuka',
                            style: AppTypography.bodyMuted.copyWith(
                              color: AppColors.white.withValues(alpha: 0.85),
                              fontSize: 12.5,
                            ),
                          ),
                        ],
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
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterRow(
    AppThemeColors colors, {
    required int allCount,
    required int unlockedCount,
    required int lockedCount,
  }) {
    final options = [
      ('semua', 'Semua ($allCount)'),
      ('terbuka', 'Terbuka ($unlockedCount)'),
      ('terkunci', 'Terkunci ($lockedCount)'),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: options.map((opt) {
          final selected = _filter == opt.$1;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: PressScale(
              child: ChoiceChip(
                label: Text(opt.$2),
                selected: selected,
                onSelected: (_) => setState(() => _filter = opt.$1),
                labelStyle: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: selected ? colors.onPrimary : colors.primary,
                ),
                selectedColor: colors.primary,
                backgroundColor: colors.surface,
                side: BorderSide(
                  color: selected ? colors.primary : colors.divider,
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
    );
  }
}
