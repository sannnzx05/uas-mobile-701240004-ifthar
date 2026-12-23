import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/takjil.dart';
import '../../providers/achievement_provider.dart';
import '../../providers/quest_provider.dart';
import '../../providers/takjil_provider.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_theme.dart';
import '../../utils/level_helper.dart';
import '../../widgets/animations.dart';
import '../../widgets/app_components.dart';
import '../../widgets/food_image.dart';
import '../../widgets/quest_sync_helper.dart';

class TakjilDetailScreen extends StatelessWidget {
  final Takjil takjil;

  const TakjilDetailScreen({
    super.key,
    required this.takjil,
  });

  Future<void> _confirmTry(BuildContext context) async {
    final colors = context.appColors;
    final provider = context.read<TakjilProvider>();
    final achievementProvider = context.read<AchievementProvider>();
    final questProvider = context.read<QuestProvider>();

    if (takjil.id == null || provider.isTried(takjil.id!)) {
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: colors.background,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          title: Text(
            'Sudah Mencoba?',
            style: TextStyle(
              color: colors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          content: Text(
            'Apakah kamu sudah mencoba ${takjil.name}?\n\n'
            'Kamu akan mendapatkan +${takjil.points} poin XP!',
            style: TextStyle(
              color: colors.textPrimary,
              height: 1.5,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(
                'Belum',
                style: TextStyle(color: colors.textSecondary),
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Sudah Coba'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !context.mounted) return;

    final previousPoints =
        provider.totalPoints + questProvider.totalQuestPoints;
    final previousLevelIndex = LevelHelper.getLevelIndex(previousPoints);
    final previouslyUnlockedCodes = achievementProvider.unlockedAchievements
        .map((a) => a.code)
        .toSet();

    final success = await provider.markAsTried(takjilId: takjil.id!);

    if (!context.mounted) return;

    if (success) {
      await achievementProvider.checkAchievements(provider.triedCount);
      if (!context.mounted) return;

      await QuestSyncHelper.syncAndCelebrate(context);
      if (!context.mounted) return;

      final newPoints = provider.totalPoints + questProvider.totalQuestPoints;
      final newLevelIndex = LevelHelper.getLevelIndex(newPoints);
      final newlyUnlocked = achievementProvider.unlockedAchievements
          .where((a) => !previouslyUnlockedCodes.contains(a.code))
          .toList();

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            backgroundColor: colors.success,
            content: Text('Mantap! Kamu mendapatkan +${takjil.points} poin XP!'),
          ),
        );

      if (newLevelIndex > previousLevelIndex) {
        await CelebrationDialogs.showLevelUp(
          context,
          newLevel: LevelHelper.getLevel(newPoints),
          totalPoints: newPoints,
        );
      }

      if (context.mounted && newlyUnlocked.isNotEmpty) {
        await CelebrationDialogs.showAchievementUnlock(
          context,
          unlocked: newlyUnlocked,
        );
      }
    } else {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            backgroundColor: colors.error,
            content: Text(
              provider.error ?? 'Gagal menyimpan progres takjil.',
            ),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Consumer<TakjilProvider>(
      builder: (context, provider, child) {
        final isTried = takjil.id != null && provider.isTried(takjil.id!);

        return Scaffold(
          backgroundColor: colors.background,
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 290,
                pinned: true,
                backgroundColor: colors.primary,
                foregroundColor: AppColors.white,
                leading: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Material(
                    color: colors.primaryDark.withValues(alpha: 0.45),
                    shape: const CircleBorder(),
                    child: IconButton(
                      tooltip: 'Kembali',
                      icon: const Icon(
                        Icons.arrow_back_rounded,
                        color: AppColors.white,
                      ),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                ),
                flexibleSpace: FlexibleSpaceBar(
                  collapseMode: CollapseMode.parallax,
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      FoodImage(
                        imagePath: takjil.image,
                        title: takjil.name,
                        category: takjil.category,
                        borderRadius: BorderRadius.zero,
                        heroTag: 'takjil_${takjil.id ?? takjil.name}',
                        isTakjil: true,
                        iconSize: 66,
                      ),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              colors.primaryDark.withValues(alpha: 0.3),
                              Colors.transparent,
                              colors.primaryDark.withValues(alpha: 0.6),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Transform.translate(
                  offset: const Offset(0, -18),
                  child: Container(
                    decoration: BoxDecoration(
                      color: colors.background,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(28),
                      ),
                    ),
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            _buildCategoryBadge(colors),
                            const SizedBox(width: 8),
                            if (isTried) _buildTriedBadge(colors),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Text(
                          takjil.name,
                          style: AppTypography.pageTitle.copyWith(
                            fontSize: 27,
                            color: colors.primary,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          takjil.description.trim().isEmpty
                              ? 'Belum ada deskripsi untuk takjil ini.'
                              : takjil.description,
                          style: AppTypography.body.copyWith(
                            color: colors.textSecondary,
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 22),
                        _buildPointsCard(colors),
                        const SizedBox(height: 16),
                        _buildHuntingStatus(colors, isTried),
                        const SizedBox(height: 18),
                        _buildMotivationCard(colors),
                        const SizedBox(height: 26),
                        PrimaryButton(
                          label: isTried
                              ? 'Sudah Pernah Dicoba'
                              : provider.isSaving
                                  ? 'Menyimpan...'
                                  : 'Saya Sudah Mencoba!',
                          icon: isTried
                              ? Icons.check_circle_rounded
                              : Icons.stars_rounded,
                          isLoading: provider.isSaving,
                          backgroundColor:
                              isTried ? colors.success : colors.primary,
                          onPressed: isTried || provider.isSaving
                              ? null
                              : () => _confirmTry(context),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCategoryBadge(AppThemeColors colors) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: colors.softAccent.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.restaurant_menu_rounded,
            size: 15,
            color: colors.primary,
          ),
          const SizedBox(width: 6),
          Text(
            takjil.category,
            style: TextStyle(
              color: colors.primary,
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTriedBadge(AppThemeColors colors) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: colors.success.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.check_circle_rounded,
            size: 15,
            color: colors.success,
          ),
          const SizedBox(width: 5),
          Text(
            'Terkumpul',
            style: TextStyle(
              color: colors.success,
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPointsCard(AppThemeColors colors) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: colors.heroGradient,
        borderRadius: BorderRadius.circular(22),
        boxShadow: colors.cardShadow,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: colors.accent.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(
              Icons.stars_rounded,
              color: colors.accent,
              size: 30,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hadiah Hunting',
                  style: TextStyle(
                    color: AppColors.white.withValues(alpha: 0.8),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 3),
                const Text(
                  'Coba dan kumpulkan poin!',
                  style: TextStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 14.5,
                  ),
                ),
              ],
            ),
          ),
          Column(
            children: [
              Text(
                '+${takjil.points}',
                style: TextStyle(
                  color: colors.accent,
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Text(
                'POIN',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHuntingStatus(AppThemeColors colors, bool isTried) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isTried
              ? colors.success.withValues(alpha: 0.5)
              : colors.divider,
        ),
        boxShadow: colors.softShadow,
      ),
      child: Row(
        children: [
          Icon(
            isTried ? Icons.check_circle_rounded : Icons.explore_rounded,
            color: isTried ? colors.success : colors.accent,
            size: 28,
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isTried ? 'Sudah Masuk Koleksimu!' : 'Belum Dicoba',
                  style: TextStyle(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 14.5,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  isTried
                      ? 'Takjil ini sudah berhasil kamu hunting.'
                      : 'Ayo coba takjil ini dan kumpulkan poinnya.',
                  style: AppTypography.bodyMuted.copyWith(
                    fontSize: 12.5,
                    color: colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMotivationCard(AppThemeColors colors) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: colors.accent.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: colors.accent.withValues(alpha: 0.45),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.lightbulb_rounded,
            color: colors.primary,
            size: 24,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Setiap takjil punya cerita dan rasa yang berbeda. Jelajahi sebanyak mungkin dan jadilah Ramadan Food Explorer!',
              style: TextStyle(
                color: colors.textPrimary,
                fontSize: 13,
                height: 1.55,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
