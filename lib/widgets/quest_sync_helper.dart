import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/quest_provider.dart';
import 'animations.dart';

/// Safely triggers a quest progress sync and displays a celebration if any
/// quest newly completed during the current action.
class QuestSyncHelper {
  QuestSyncHelper._();

  static Future<void> syncAndCelebrate(
    BuildContext context, {
    bool showDialog = true,
  }) async {
    QuestProvider? questProvider;
    try {
      questProvider = context.read<QuestProvider>();
    } catch (_) {
      return;
    }

    final completed = await questProvider.syncQuestProgress();
    if (!context.mounted || completed.isEmpty) return;

    if (showDialog) {
      await CelebrationDialogs.showQuestCompleted(context, quests: completed);
    } else {
      final totalBonus =
          completed.fold<int>(0, (sum, q) => sum + q.rewardPoints);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Quest selesai: ${completed.first.title} (+$totalBonus XP)!',
          ),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }
}
