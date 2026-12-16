import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/food.dart';
import '../providers/favorite_provider.dart';
import '../providers/food_provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_theme.dart';
import '../widgets/animations.dart';
import '../widgets/app_components.dart';
import '../widgets/food_image.dart';
import '../widgets/quest_sync_helper.dart';
import 'planner/meal_plan_form_screen.dart';

class FoodDetailScreen extends StatefulWidget {
  final Food food;
  final String? heroTag;

  const FoodDetailScreen({
    super.key,
    required this.food,
    this.heroTag,
  });

  @override
  State<FoodDetailScreen> createState() => _FoodDetailScreenState();
}

class _FoodDetailScreenState extends State<FoodDetailScreen> {
  final Set<int> _completedSteps = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      try {
        await context.read<FoodProvider>().recordFoodViewed(widget.food);
        if (!mounted) return;
        await QuestSyncHelper.syncAndCelebrate(context, showDialog: false);
      } catch (_) {
        // Ignore if provider isn't mounted in isolated widget tests
      }
    });
  }

  Future<void> _markAsTried(BuildContext context) async {
    final food = widget.food;
    if (food.id == null) return;

    final foodProvider = context.read<FoodProvider>();
    if (foodProvider.isTried(food.id)) return;

    final success = await foodProvider.markFoodAsTried(food.id!);
    if (!context.mounted) return;

    if (success) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            backgroundColor: context.appColors.success,
            content: Text('${food.name} ditandai sudah dimasak / dicoba!'),
          ),
        );
      await QuestSyncHelper.syncAndCelebrate(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final food = widget.food;
    final effectiveHeroTag = widget.heroTag ?? 'food_${food.id ?? food.name}';
    final isSahur = food.category.toLowerCase() == 'sahur';

    final steps = _splitSteps(food.steps);
    final ingredients = _splitIngredients(food.ingredients);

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
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 12, top: 6, bottom: 6),
                child: Selector<FavoriteProvider, bool>(
                  selector: (_, provider) => provider.isFavorite(food.id),
                  builder: (context, isFavorite, _) {
                    return AnimatedFavoriteButton(
                      isFavorite: isFavorite,
                      size: 23,
                      activeColor: colors.accent,
                      inactiveColor: AppColors.white,
                      containerColor:
                          colors.primaryDark.withValues(alpha: 0.45),
                      onTap: food.id == null
                          ? null
                          : () async {
                              final result = await context
                                  .read<FavoriteProvider>()
                                  .toggleFavorite(food.id!);

                              if (!context.mounted) return;

                              ScaffoldMessenger.of(context)
                                ..hideCurrentSnackBar()
                                ..showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      result
                                          ? '${food.name} ditambahkan ke favorit'
                                          : '${food.name} dihapus dari favorit',
                                    ),
                                    duration: const Duration(seconds: 2),
                                  ),
                                );
                              if (result) {
                                await QuestSyncHelper.syncAndCelebrate(
                                  context,
                                  showDialog: false,
                                );
                              }
                            },
                    );
                  },
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              collapseMode: CollapseMode.parallax,
              background: Stack(
                fit: StackFit.expand,
                children: [
                  FoodImage(
                    imagePath: food.image,
                    title: food.name,
                    category: food.category,
                    borderRadius: BorderRadius.zero,
                    heroTag: effectiveHeroTag,
                    iconSize: 64,
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          colors.primaryDark.withValues(alpha: 0.35),
                          Colors.transparent,
                          colors.primaryDark.withValues(alpha: 0.65),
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
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(28)),
                ),
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 36),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        _buildCategoryBadge(context, isSahur),
                        const SizedBox(width: 8),
                        _buildMetaChip(
                          context,
                          Icons.schedule_rounded,
                          '${food.prepTime} menit',
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(
                      food.name,
                      style: AppTypography.pageTitle.copyWith(
                        fontSize: 27,
                        color: colors.primary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      food.description.trim().isEmpty
                          ? 'Belum ada deskripsi untuk menu ini.'
                          : food.description,
                      style: AppTypography.body.copyWith(
                        color: colors.textSecondary,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 18),
                    _buildQuickSpecsGrid(context, food),
                    const SizedBox(height: 18),
                    _buildActionRow(context, food, isSahur),
                    const SizedBox(height: 26),
                    SectionHeading(
                      title: 'Bahan-bahan & Takaran',
                      subtitle: '${ingredients.length} bahan diperlukan',
                    ),
                    const SizedBox(height: 12),
                    _buildIngredientsCard(context, ingredients),
                    const SizedBox(height: 26),
                    SectionHeading(
                      title: 'Tutorial Memasak',
                      subtitle: steps.isEmpty
                          ? 'Langkah memasak'
                          : '${_completedSteps.length}/${steps.length} langkah selesai (ketuk untuk centang)',
                    ),
                    const SizedBox(height: 12),
                    _buildStepsCard(context, steps),
                    if (food.cookingTips.isNotEmpty ||
                        food.storageInfo.isNotEmpty) ...[
                      const SizedBox(height: 24),
                      _buildTipsAndStorageSection(context, food),
                    ],
                    const SizedBox(height: 26),
                    _buildSimilarFoodsSection(context, food),
                    const SizedBox(height: 24),
                    _buildBottomMessage(context),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryBadge(BuildContext context, bool isSahur) {
    final colors = context.appColors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: isSahur
            ? colors.primary.withValues(alpha: 0.09)
            : colors.accent.withValues(alpha: 0.24),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isSahur ? Icons.wb_twilight_rounded : Icons.restaurant_rounded,
            size: 15,
            color: colors.primary,
          ),
          const SizedBox(width: 6),
          Text(
            isSahur ? 'Menu Sahur' : 'Menu Buka Puasa',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: colors.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetaChip(BuildContext context, IconData icon, String label) {
    final colors = context.appColors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.divider),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: colors.primary),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: colors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickSpecsGrid(BuildContext context, Food food) {
    final colors = context.appColors;
    final specs = [
      (
        icon: Icons.signal_cellular_alt_rounded,
        label: 'Kesulitan',
        value: food.difficulty,
      ),
      (
        icon: Icons.people_outline_rounded,
        label: 'Porsi',
        value: '${food.servings} orang',
      ),
      (
        icon: Icons.payments_outlined,
        label: 'Estimasi Biaya',
        value: food.estimatedCost,
      ),
    ];

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.divider),
        boxShadow: colors.softShadow,
      ),
      child: Row(
        children: specs.asMap().entries.map((entry) {
          final item = entry.value;
          final isLast = entry.key == specs.length - 1;
          return Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              decoration: isLast
                  ? null
                  : BoxDecoration(
                      border: Border(
                        right: BorderSide(color: colors.divider),
                      ),
                    ),
              child: Column(
                children: [
                  Icon(item.icon, size: 20, color: colors.primary),
                  const SizedBox(height: 5),
                  Text(
                    item.label,
                    style: AppTypography.caption.copyWith(
                      color: colors.textSecondary,
                      fontSize: 10.5,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.value,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: colors.primary,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildActionRow(BuildContext context, Food food, bool isSahur) {
    final colors = context.appColors;
    final isTried = context.watch<FoodProvider>().isTried(food.id);

    return Row(
      children: [
        Expanded(
          child: PrimaryButton(
            label: isTried ? 'Sudah Dicoba' : 'Tandai Sudah Masak',
            icon: isTried
                ? Icons.check_circle_rounded
                : Icons.task_alt_rounded,
            backgroundColor: isTried ? colors.success : colors.primary,
            onPressed: (food.id == null || isTried)
                ? null
                : () => _markAsTried(context),
          ),
        ),
        const SizedBox(width: 10),
        SecondaryButton(
          label: 'Jadwalkan',
          icon: Icons.calendar_month_rounded,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => MealPlanFormScreen(
                  selectedDate: DateTime.now(),
                  initialFoodId: food.id,
                  initialMealType: isSahur ? 'sahur' : 'iftar',
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildIngredientsCard(
    BuildContext context,
    List<String> ingredients,
  ) {
    final colors = context.appColors;
    if (ingredients.isEmpty) {
      return _emptyContentCard(context, 'Informasi bahan belum tersedia.');
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: _cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (int i = 0; i < ingredients.length; i++)
            Padding(
              padding: EdgeInsets.only(
                bottom: i == ingredients.length - 1 ? 0 : 12,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Icon(
                      Icons.check_circle_rounded,
                      color: colors.success,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      ingredients[i],
                      style: AppTypography.body.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStepsCard(BuildContext context, List<String> steps) {
    final colors = context.appColors;
    if (steps.isEmpty) {
      return _emptyContentCard(context, 'Langkah memasak belum tersedia.');
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(context),
      child: Column(
        children: [
          for (int i = 0; i < steps.length; i++) ...[
            InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () {
                setState(() {
                  if (_completedSteps.contains(i)) {
                    _completedSteps.remove(i);
                  } else {
                    _completedSteps.add(i);
                  }
                });
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      width: 28,
                      height: 28,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: _completedSteps.contains(i)
                            ? colors.success
                            : colors.primary,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: _completedSteps.contains(i)
                          ? const Icon(
                              Icons.check_rounded,
                              size: 17,
                              color: AppColors.white,
                            )
                          : Text(
                              '${i + 1}',
                              style: const TextStyle(
                                color: AppColors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                              ),
                            ),
                    ),
                    const SizedBox(width: 13),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 3),
                        child: Text(
                          steps[i],
                          style: AppTypography.body.copyWith(
                            color: _completedSteps.contains(i)
                                ? colors.textSecondary
                                : colors.textPrimary,
                            decoration: _completedSteps.contains(i)
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (i != steps.length - 1)
              Divider(height: 10, color: colors.divider),
          ],
        ],
      ),
    );
  }

  Widget _buildTipsAndStorageSection(BuildContext context, Food food) {
    final colors = context.appColors;

    return Column(
      children: [
        if (food.cookingTips.isNotEmpty)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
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
                Icon(Icons.lightbulb_rounded, color: colors.primary, size: 22),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tips Memasak',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13.5,
                          color: colors.primary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        food.cookingTips,
                        style: AppTypography.body.copyWith(
                          fontSize: 13,
                          color: colors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        if (food.storageInfo.isNotEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: _cardDecoration(context),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.kitchen_rounded, color: colors.primary, size: 22),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Info Penyimpanan',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13.5,
                          color: colors.primary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        food.storageInfo,
                        style: AppTypography.bodyMuted.copyWith(
                          fontSize: 13,
                          color: colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildSimilarFoodsSection(BuildContext context, Food food) {
    final similar = context.watch<FoodProvider>().similarFoods(food, limit: 5);
    if (similar.isEmpty) return const SizedBox.shrink();

    final colors = context.appColors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeading(
          title: 'Rekomendasi Menu Serupa',
          subtitle: 'Pilihan lain yang mungkin cocok dengan seleramu',
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 192,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: similar.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final item = similar[index];
              final tag = 'similar_${food.id}_${item.id ?? item.name}';
              return PressScale(
                child: SizedBox(
                  width: 152,
                  child: Material(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(20),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => FoodDetailScreen(
                              food: item,
                              heroTag: tag,
                            ),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: colors.divider),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FoodImage(
                              imagePath: item.image,
                              title: item.name,
                              category: item.category,
                              width: double.infinity,
                              height: 102,
                              borderRadius: BorderRadius.circular(14),
                              heroTag: tag,
                              iconSize: 28,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: colors.primary,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              '${item.prepTime} mnt • ${item.difficulty}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.caption.copyWith(
                                color: colors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  List<String> _splitIngredients(String content) {
    final lines = content
        .split(RegExp(r'\r?\n'))
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .toList();

    if (lines.length == 1 && lines.first.contains(',')) {
      return lines.first
          .split(',')
          .map((item) => item.trim().replaceAll(RegExp(r'\.$'), ''))
          .where((item) => item.isNotEmpty)
          .map((item) => item[0].toUpperCase() + item.substring(1))
          .toList();
    }

    return lines
        .map((item) => item.replaceFirst(RegExp(r'^(\d+[\.\)]|[-•])\s*'), ''))
        .where((item) => item.isNotEmpty)
        .toList();
  }

  List<String> _splitSteps(String content) {
    return content
        .split(RegExp(r'\r?\n'))
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .map((item) => item.replaceFirst(RegExp(r'^(\d+[\.\)]|[-•])\s*'), ''))
        .where((item) => item.isNotEmpty)
        .toList();
  }

  BoxDecoration _cardDecoration(BuildContext context) {
    final colors = context.appColors;
    return BoxDecoration(
      color: colors.surface,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: colors.divider),
      boxShadow: colors.softShadow,
    );
  }

  Widget _emptyContentCard(BuildContext context, String message) {
    final colors = context.appColors;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: _cardDecoration(context),
      child: Text(
        message,
        style: AppTypography.bodyMuted.copyWith(
          fontStyle: FontStyle.italic,
          color: colors.textSecondary,
        ),
      ),
    );
  }

  Widget _buildBottomMessage(BuildContext context) {
    final colors = context.appColors;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: colors.heroGradient,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          Icon(
            Icons.favorite_rounded,
            color: colors.accent,
            size: 26,
          ),
          const SizedBox(height: 8),
          const Text(
            'Selamat Menikmati!',
            style: TextStyle(
              color: AppColors.white,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Semoga hidangan ini menambah kehangatan Ramadan-mu.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.white.withValues(alpha: 0.88),
              fontSize: 12.5,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
