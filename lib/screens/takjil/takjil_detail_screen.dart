import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/takjil.dart';
import '../../providers/achievement_provider.dart';
import '../../providers/takjil_provider.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_theme.dart';
import '../../utils/level_helper.dart';
import '../../widgets/animations.dart';
import '../../widgets/app_components.dart';
import '../../widgets/food_image.dart';

class TakjilDetailScreen extends StatelessWidget {
  final Takjil takjil;

  const TakjilDetailScreen({
    super.key,
    required this.takjil,
  });

  Future<void> _confirmTry(BuildContext context) async {
    final provider = context.read<TakjilProvider>();
    final achievementProvider = context.read<AchievementProvider>();

    if (takjil.id == null || provider.isTried(takjil.id!)) {
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.cream,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          title: const Text(
            'Sudah Mencoba?',
            style: TextStyle(
              color: AppColors.burgundy,
              fontWeight: FontWeight.w700,
            ),
          ),
          content: Text(
            'Apakah kamu sudah mencoba ${takjil.name}?\n\n'
            'Kamu akan mendapatkan +${takjil.points} poin XP!',
            style: const TextStyle(
              color: AppColors.textPrimary,
              height: 1.5,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text(
                'Belum',
                style: TextStyle(color: AppColors.textSecondary),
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

    final previousPoints = provider.totalPoints;
    final previousLevelIndex = LevelHelper.getLevelIndex(previousPoints);
    final previouslyUnlockedCodes = achievementProvider.unlockedAchievements
        .map((a) => a.code)
        .toSet();

    final success = await provider.markAsTried(takjilId: takjil.id!);

    if (!context.mounted) return;

    if (success) {
      await achievementProvider.checkAchievements(provider.triedCount);
      if (!context.mounted) return;

      final newPoints = provider.totalPoints;
      final newLevelIndex = LevelHelper.getLevelIndex(newPoints);
      final newlyUnlocked = achievementProvider.unlockedAchievements
          .where((a) => !previouslyUnlockedCodes.contains(a.code))
          .toList();

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            backgroundColor: AppColors.olive,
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
            backgroundColor: AppColors.error,
            content: Text(
              provider.error ?? 'Gagal menyimpan progres takjil.',
            ),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TakjilProvider>(
      builder: (context, provider, child) {
        final isTried = takjil.id != null && provider.isTried(takjil.id!);

        return Scaffold(
          backgroundColor: AppColors.cream,
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 290,
                pinned: true,
                backgroundColor: AppColors.burgundy,
                foregroundColor: AppColors.white,
                leading: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Material(
                    color: AppColors.burgundyDark.withValues(alpha: 0.45),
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
                              AppColors.burgundyDark.withValues(alpha: 0.3),
                              Colors.transparent,
                              AppColors.burgundyDark.withValues(alpha: 0.6),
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
                    decoration: const BoxDecoration(
                      color: AppColors.cream,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(28),
                      ),
                    ),
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            _buildCategoryBadge(),
                            const SizedBox(width: 8),
                            if (isTried) _buildTriedBadge(),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Text(
                          takjil.name,
                          style: AppTypography.pageTitle.copyWith(fontSize: 27),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          takjil.description.trim().isEmpty
                              ? 'Belum ada deskripsi untuk takjil ini.'
                              : takjil.description,
                          style: AppTypography.body.copyWith(
                            color: AppColors.textSecondary,
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 22),
                        _buildPointsCard(),
                        const SizedBox(height: 16),
                        _buildHuntingStatus(isTried),
                        const SizedBox(height: 18),
                        _buildMotivationCard(),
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
                              isTried ? AppColors.olive : AppColors.burgundy,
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

  Widget _buildCategoryBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.softPink.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.restaurant_menu_rounded,
            size: 15,
            color: AppColors.burgundy,
          ),
          const SizedBox(width: 6),
          Text(
            takjil.category,
            style: const TextStyle(
              color: AppColors.burgundy,
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTriedBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.olive.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.check_circle_rounded,
            size: 15,
            color: AppColors.olive,
          ),
          SizedBox(width: 5),
          Text(
            'Terkumpul',
            style: TextStyle(
              color: AppColors.olive,
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPointsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.heroGradient,
        borderRadius: BorderRadius.circular(22),
        boxShadow: AppColors.cardShadow,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.gold.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(
              Icons.stars_rounded,
              color: AppColors.gold,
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
                    color: AppColors.cream.withValues(alpha: 0.8),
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
                style: const TextStyle(
                  color: AppColors.gold,
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Text(
                'POIN',
                style: TextStyle(
                  color: AppColors.cream,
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

  Widget _buildHuntingStatus(bool isTried) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isTried
              ? AppColors.olive.withValues(alpha: 0.5)
              : AppColors.divider,
        ),
        boxShadow: AppColors.softShadow,
      ),
      child: Row(
        children: [
          Icon(
            isTried ? Icons.check_circle_rounded : Icons.explore_rounded,
            color: isTried ? AppColors.olive : AppColors.gold,
            size: 28,
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isTried ? 'Sudah Masuk Koleksimu!' : 'Belum Dicoba',
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 14.5,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  isTried
                      ? 'Takjil ini sudah berhasil kamu hunting.'
                      : 'Ayo coba takjil ini dan kumpulkan poinnya.',
                  style: AppTypography.bodyMuted.copyWith(fontSize: 12.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMotivationCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: AppColors.gold.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.gold.withValues(alpha: 0.45),
        ),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.lightbulb_rounded,
            color: AppColors.burgundy,
            size: 24,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Setiap takjil punya cerita dan rasa yang berbeda. Jelajahi sebanyak mungkin dan jadilah Ramadan Food Explorer!',
              style: TextStyle(
                color: AppColors.textPrimary,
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
