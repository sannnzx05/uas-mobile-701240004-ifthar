import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/achievement.dart';
import '../utils/app_colors.dart';
import '../utils/app_theme.dart';
import '../utils/level_helper.dart';
import 'app_components.dart';

class AchievementCard extends StatelessWidget {
  final Achievement achievement;
  final int currentTriedCount;

  const AchievementCard({
    super.key,
    required this.achievement,
    required this.currentTriedCount,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final isUnlocked = achievement.unlockedAt != null;
    final target = LevelHelper.getAchievementTarget(achievement.code);
    final clampedCount = currentTriedCount.clamp(0, target);
    final progress = target > 0 ? (clampedCount / target).clamp(0.0, 1.0) : 0.0;

    final unlockedDate = achievement.unlockedAt != null
        ? DateTime.tryParse(achievement.unlockedAt!)
        : null;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isUnlocked
              ? colors.accent.withValues(alpha: 0.85)
              : colors.divider,
          width: isUnlocked ? 1.4 : 1,
        ),
        boxShadow: colors.softShadow,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              gradient: isUnlocked ? colors.accentGradient : null,
              color: isUnlocked ? null : colors.background,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isUnlocked ? colors.accent : colors.divider,
              ),
            ),
            alignment: Alignment.center,
            child: isUnlocked
                ? Text(
                    achievement.icon,
                    style: const TextStyle(fontSize: 26),
                  )
                : Icon(
                    Icons.lock_outline_rounded,
                    color: colors.textSecondary,
                    size: 24,
                  ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        achievement.title,
                        style: AppTypography.cardTitle.copyWith(
                          color: isUnlocked
                              ? colors.primary
                              : colors.textPrimary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: isUnlocked
                            ? colors.success.withValues(alpha: 0.14)
                            : colors.background,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isUnlocked
                                ? Icons.verified_rounded
                                : Icons.hourglass_bottom_rounded,
                            size: 12,
                            color: isUnlocked
                                ? colors.success
                                : colors.textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            isUnlocked ? 'Terbuka' : '$clampedCount/$target',
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: isUnlocked
                                  ? colors.success
                                  : colors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  achievement.description,
                  style: AppTypography.bodyMuted.copyWith(
                    fontSize: 12.5,
                    color: colors.textSecondary,
                  ),
                ),
                if (isUnlocked && unlockedDate != null) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.event_available_rounded,
                        size: 13,
                        color: colors.success,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        'Diraih ${DateFormat('dd MMM yyyy, HH:mm', 'id_ID').format(unlockedDate)}',
                        style: AppTypography.caption.copyWith(
                          color: colors.success,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ] else if (!isUnlocked) ...[
                  const SizedBox(height: 10),
                  AnimatedProgressBar(
                    value: progress,
                    height: 6,
                    backgroundColor: colors.background,
                    valueColor: colors.accent,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
