import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../models/quest.dart';
import '../../providers/quest_provider.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_theme.dart';
import '../../widgets/animations.dart';
import '../../widgets/app_components.dart';
import '../../widgets/ramadan_visuals.dart';

class QuestScreen extends StatefulWidget {
  const QuestScreen({super.key});

  @override
  State<QuestScreen> createState() => _QuestScreenState();
}

class _QuestScreenState extends State<QuestScreen> {
  String _selectedTab = 'daily';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<QuestProvider>().syncQuestProgress();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: const Text('Quest & Tantangan'),
      ),
      body: Consumer<QuestProvider>(
        builder: (context, questProvider, child) {
          if (questProvider.isLoading && questProvider.quests.isEmpty) {
            return const AppLoadingState(message: 'Memuat quest Ramadan...');
          }

          if (questProvider.error != null && questProvider.quests.isEmpty) {
            return AppErrorState(
              title: 'Gagal Memuat Quest',
              message: questProvider.error!,
              onRetry: questProvider.loadQuests,
            );
          }

          final displayedQuests = switch (_selectedTab) {
            'weekly' => questProvider.weeklyQuests,
            'ramadan' => questProvider.ramadanQuests,
            'completed' => questProvider.completedQuests,
            _ => questProvider.dailyQuests,
          };

          final totalCount = questProvider.quests.length;
          final completedCount = questProvider.completedQuests.length;
          final overallProgress = totalCount == 0
              ? 0.0
              : (completedCount / totalCount).clamp(0.0, 1.0);

          return RefreshIndicator(
            color: colors.primary,
            onRefresh: questProvider.syncQuestProgress,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
              children: [
                _buildHeroCard(
                  context,
                  questXp: questProvider.totalQuestPoints,
                  completedCount: completedCount,
                  totalCount: totalCount,
                  progress: overallProgress,
                ),
                const SizedBox(height: 18),
                _buildCategoryTabs(questProvider),
                const SizedBox(height: 16),
                if (displayedQuests.isEmpty)
                  AppEmptyState(
                    icon: Icons.task_alt_rounded,
                    title: _selectedTab == 'completed'
                        ? 'Belum Ada Quest Selesai'
                        : 'Belum Ada Quest Tersedia',
                    subtitle: _selectedTab == 'completed'
                        ? 'Selesaikan Daily Quest, Weekly Quest, atau Ramadan Challenge untuk melihatnya di sini.'
                        : 'Quest baru akan muncul secara otomatis.',
                  )
                else
                  ...displayedQuests.asMap().entries.map(
                        (entry) => StaggeredReveal(
                          index: entry.key,
                          child: _QuestCard(quest: entry.value),
                        ),
                      ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeroCard(
    BuildContext context, {
    required int questXp,
    required int completedCount,
    required int totalCount,
    required double progress,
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
                        color: colors.accent.withValues(alpha: 0.22),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.bolt_rounded,
                            color: colors.accent,
                            size: 15,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'RAMADAN QUESTS',
                            style: TextStyle(
                              color: colors.accent,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '$completedCount / $totalCount selesai',
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    AnimatedCounter(
                      value: questXp,
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 34,
                        fontWeight: FontWeight.w800,
                        height: 1,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4, left: 6),
                      child: Text(
                        'QUEST XP',
                        style: TextStyle(
                          color: colors.accent,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                AnimatedProgressBar(
                  value: progress,
                  height: 9,
                  backgroundColor: Colors.white24,
                  valueColor: colors.accent,
                ),
                const SizedBox(height: 8),
                Text(
                  'Selesaikan misi harian, mingguan, dan tantangan Ramadan untuk mengumpulkan bonus poin.',
                  style: TextStyle(
                    color: AppColors.white.withValues(alpha: 0.86),
                    fontSize: 12,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryTabs(QuestProvider provider) {
    final colors = context.appColors;
    final tabs = [
      ('daily', 'Daily (${provider.dailyQuests.length})'),
      ('weekly', 'Weekly (${provider.weeklyQuests.length})'),
      ('ramadan', 'Ramadan Challenge (${provider.ramadanQuests.length})'),
      ('completed', 'Completed (${provider.completedQuests.length})'),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: tabs.map((tab) {
          final selected = _selectedTab == tab.$1;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: PressScale(
              child: ChoiceChip(
                label: Text(tab.$2),
                selected: selected,
                onSelected: (_) => setState(() => _selectedTab = tab.$1),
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

class _QuestCard extends StatelessWidget {
  final Quest quest;

  const _QuestCard({required this.quest});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final isCompleted = quest.isCompleted;
    final isLocked = quest.isLocked;

    final completedDate = quest.completedAt != null
        ? DateTime.tryParse(quest.completedAt!)
        : null;

    final categoryLabel = switch (quest.category) {
      'daily' => 'Daily Quest',
      'weekly' => 'Weekly Quest',
      _ => 'Ramadan Challenge',
    };

    final statusLabel = isCompleted
        ? 'Selesai'
        : (isLocked ? 'Terkunci' : 'Aktif');

    final statusColor = isCompleted
        ? colors.success
        : (isLocked ? colors.textSecondary : colors.primary);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isCompleted
              ? colors.success.withValues(alpha: 0.6)
              : colors.divider,
          width: isCompleted ? 1.4 : 1,
        ),
        boxShadow: colors.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: colors.softAccent.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  categoryLabel,
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: colors.primary,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  statusLabel,
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: statusColor,
                  ),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: colors.accent.withValues(alpha: 0.22),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.stars_rounded, size: 13, color: colors.primary),
                    const SizedBox(width: 3),
                    Text(
                      '+${quest.rewardPoints} XP',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: colors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: isCompleted
                      ? colors.success.withValues(alpha: 0.14)
                      : colors.background,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  isCompleted
                      ? Icons.check_circle_rounded
                      : (isLocked
                          ? Icons.lock_outline_rounded
                          : Icons.flag_rounded),
                  color: statusColor,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      quest.title,
                      style: AppTypography.cardTitle.copyWith(
                        color: colors.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      quest.description,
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
          const SizedBox(height: 14),
          AnimatedProgressBar(
            value: quest.progressRatio,
            height: 8,
            backgroundColor: colors.background,
            valueColor: isCompleted ? colors.success : colors.accent,
          ),
          const SizedBox(height: 7),
          Row(
            children: [
              Text(
                'Progress: ${quest.progress} / ${quest.target}',
                style: AppTypography.caption.copyWith(
                  color: colors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              if (completedDate != null)
                Text(
                  'Selesai ${DateFormat('dd MMM, HH:mm', 'id_ID').format(completedDate)}',
                  style: AppTypography.caption.copyWith(
                    color: colors.success,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
