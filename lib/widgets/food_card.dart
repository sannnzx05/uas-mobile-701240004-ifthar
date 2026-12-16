import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/food.dart';
import '../providers/favorite_provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_theme.dart';
import 'animations.dart';
import 'app_components.dart';
import 'food_image.dart';
import 'quest_sync_helper.dart';

class FoodCard extends StatelessWidget {
  final Food food;
  final VoidCallback onTap;
  final String heroPrefix;
  final bool compact;

  const FoodCard({
    super.key,
    required this.food,
    required this.onTap,
    this.heroPrefix = 'food',
    this.compact = false,
  });

  String get heroTag => '${heroPrefix}_${food.id ?? food.name}';

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final isSahur = food.category.toLowerCase() == 'sahur';

    return PressScale(
      child: Container(
        margin: EdgeInsets.only(bottom: compact ? 0 : 14),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: colors.divider),
          boxShadow: colors.softShadow,
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  FoodImage(
                    imagePath: food.image,
                    title: food.name,
                    category: food.category,
                    width: compact ? 88 : 102,
                    height: compact ? 88 : 102,
                    borderRadius: BorderRadius.circular(16),
                    heroTag: heroTag,
                    iconSize: compact ? 30 : 34,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            _CategoryPill(isSahur: isSahur),
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 3.5,
                              ),
                              decoration: BoxDecoration(
                                color: colors.background,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                food.difficulty,
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: colors.textSecondary,
                                ),
                              ),
                            ),
                            const Spacer(),
                            _FavoriteToggle(food: food),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Text(
                          food.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.cardTitle.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          food.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.bodyMuted.copyWith(
                            fontSize: 12,
                            color: colors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(
                              Icons.schedule_rounded,
                              size: 14,
                              color: colors.textSecondary,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${food.prepTime} mnt',
                              style: AppTypography.caption.copyWith(
                                color: colors.textSecondary,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Icon(
                              Icons.people_outline_rounded,
                              size: 14,
                              color: colors.textSecondary,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              '${food.servings} porsi',
                              style: AppTypography.caption.copyWith(
                                color: colors.textSecondary,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              'Resep',
                              style: AppTypography.caption.copyWith(
                                color: colors.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(width: 2),
                            Icon(
                              Icons.arrow_forward_rounded,
                              size: 13,
                              color: colors.primary,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryPill extends StatelessWidget {
  final bool isSahur;

  const _CategoryPill({required this.isSahur});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: isSahur
            ? colors.primary.withValues(alpha: 0.08)
            : colors.accent.withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isSahur ? Icons.wb_twilight_rounded : Icons.wb_sunny_rounded,
            size: 12,
            color: colors.primary,
          ),
          const SizedBox(width: 4),
          Text(
            isSahur ? 'Sahur' : 'Iftar',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: colors.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class _FavoriteToggle extends StatelessWidget {
  final Food food;

  const _FavoriteToggle({required this.food});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Selector<FavoriteProvider, bool>(
      selector: (_, provider) => provider.isFavorite(food.id),
      builder: (context, isFavorite, _) {
        return AnimatedFavoriteButton(
          isFavorite: isFavorite,
          size: 19,
          activeColor: colors.primary,
          inactiveColor: colors.textSecondary,
          containerColor: isFavorite
              ? colors.softAccent.withValues(alpha: 0.5)
              : colors.background,
          onTap: food.id == null
              ? null
              : () async {
                  final added = await context
                      .read<FavoriteProvider>()
                      .toggleFavorite(food.id!);
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(
                          added
                              ? '${food.name} disimpan ke favorit'
                              : '${food.name} dihapus dari favorit',
                        ),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  if (added) {
                    await QuestSyncHelper.syncAndCelebrate(
                      context,
                      showDialog: false,
                    );
                  }
                },
        );
      },
    );
  }
}
