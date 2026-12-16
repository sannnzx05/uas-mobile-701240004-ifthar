import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../models/food.dart';
import '../../models/meal_plan.dart';
import '../../models/takjil.dart';
import '../../providers/favorite_provider.dart';
import '../../providers/food_provider.dart';
import '../../providers/meal_plan_provider.dart';
import '../../providers/quest_provider.dart';
import '../../providers/takjil_provider.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_theme.dart';
import '../../utils/level_helper.dart';
import '../../widgets/animations.dart';
import '../../widgets/app_components.dart';
import '../../widgets/food_card.dart';
import '../../widgets/food_image.dart';
import '../../widgets/ramadan_visuals.dart';
import '../favorites/favorites_screen.dart';
import '../food_detail_screen.dart';
import '../hunting/hunting_screen.dart';
import '../hunting/quest_screen.dart';
import '../iftar/iftar_screen.dart';
import '../planner/meal_plan_screen.dart';
import '../sahur/sahur_screen.dart';
import '../takjil/takjil_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  final ValueChanged<int>? onNavigateTab;

  const HomeScreen({
    super.key,
    this.onNavigateTab,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedMenuFilter = 'semua';
  String _selectedTimeFilter = 'semua'; // semua, cepat, santai
  String _selectedDifficultyFilter = 'semua'; // semua, Mudah, Sedang
  String _selectedCuratedKey = 'untukmu';

  void _goToTab(int index, Widget fallbackPage) {
    if (widget.onNavigateTab != null) {
      widget.onNavigateTab!(index);
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => fallbackPage),
    );
  }

  List<Food> _getCuratedList(
    FoodProvider foodProvider,
    FavoriteProvider favoriteProvider,
  ) {
    return switch (_selectedCuratedKey) {
      'sahur_praktis' => foodProvider.practicalSahurFoods,
      'iftar_favorit' => foodProvider.iftarFavoriteStyleFoods,
      'hemat' => foodProvider.budgetFriendlyFoods,
      'sehat' => foodProvider.healthyFoods,
      'keluarga' => foodProvider.familyFoods,
      'spesial' => foodProvider.specialRamadanFoods,
      'cepat' => foodProvider.quickCookFoods,
      'populer' => foodProvider.popularFoods,
      _ => foodProvider.personalizedFoods(favoriteProvider.favoriteFoods),
    };
  }

  List<Food> _applyDiscoveryFilters(FoodProvider foodProvider) {
    Iterable<Food> list = switch (_selectedMenuFilter) {
      'sahur' => foodProvider.sahurFoods,
      'iftar' => foodProvider.iftarFoods,
      _ => foodProvider.foods,
    };

    if (_selectedTimeFilter == 'cepat') {
      list = list.where((f) => f.prepTime <= 20);
    } else if (_selectedTimeFilter == 'santai') {
      list = list.where((f) => f.prepTime > 20);
    }

    if (_selectedDifficultyFilter != 'semua') {
      list = list.where((f) => f.difficulty == _selectedDifficultyFilter);
    }

    return list.take(6).toList();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Consumer5<FoodProvider, TakjilProvider, MealPlanProvider,
            FavoriteProvider, QuestProvider>(
          builder: (
            context,
            foodProvider,
            takjilProvider,
            mealPlanProvider,
            favoriteProvider,
            questProvider,
            child,
          ) {
            final foods = foodProvider.foods;
            final dailyPicks = foodProvider.dailyRecommendations;
            final curatedFoods =
                _getCuratedList(foodProvider, favoriteProvider).take(6).toList();
            final filteredFoods = _applyDiscoveryFilters(foodProvider);
            final recommendedTakjils = takjilProvider.takjils.take(6).toList();

            final mealPlans = List<MealPlan>.from(mealPlanProvider.mealPlans)
              ..sort((a, b) {
                final dateComparison = a.mealDate.compareTo(b.mealDate);
                if (dateComparison != 0) return dateComparison;
                if (a.mealType == b.mealType) return 0;
                return a.mealType == 'sahur' ? -1 : 1;
              });

            final displayedPlans = mealPlans.take(3).toList();

            return RefreshIndicator(
              color: colors.primary,
              onRefresh: () async {
                await Future.wait([
                  foodProvider.loadFoods(),
                  takjilProvider.loadTakjils(),
                  mealPlanProvider.loadMealPlans(),
                  favoriteProvider.loadFavorites(),
                  questProvider.syncQuestProgress(),
                ]);
              },
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 100),
                children: [
                  _buildHeader(context, favoriteProvider.totalFavorites),
                  const SizedBox(height: 20),
                  StaggeredReveal(
                    index: 0,
                    child: _buildHeroBanner(context),
                  ),
                  const SizedBox(height: 18),
                  StaggeredReveal(
                    index: 1,
                    child: _buildQuickShortcuts(
                      context,
                      foodProvider: foodProvider,
                      mealCount: mealPlans.length,
                      takjilCount: takjilProvider.takjils.length,
                    ),
                  ),
                  const SizedBox(height: 24),
                  StaggeredReveal(
                    index: 2,
                    child: _buildHuntingProgressCard(
                      context,
                      takjilProvider,
                      questProvider,
                    ),
                  ),
                  if (dailyPicks.isNotEmpty) ...[
                    const SizedBox(height: 26),
                    const SectionHeading(
                      title: 'Rekomendasi Hari Ini',
                      subtitle: 'Pilihan sahur & berbuka spesial untuk hari ini',
                    ),
                    const SizedBox(height: 12),
                    _buildHorizontalFoodStrip(
                      context,
                      dailyPicks,
                      heroPrefix: 'daily_food',
                    ),
                  ],
                  const SizedBox(height: 26),
                  SectionHeading(
                    title: 'Koleksi Menu Spesial',
                    subtitle: 'Sesuaikan dengan selera, waktu & kebutuhanmu',
                  ),
                  const SizedBox(height: 12),
                  _buildCuratedCategoryChips(context),
                  const SizedBox(height: 12),
                  if (curatedFoods.isNotEmpty)
                    _buildHorizontalFoodStrip(
                      context,
                      curatedFoods,
                      heroPrefix: 'curated_food_$_selectedCuratedKey',
                    )
                  else
                    const AppEmptyState(
                      icon: Icons.restaurant_menu_rounded,
                      title: 'Belum Ada Menu',
                      subtitle: 'Menu untuk koleksi ini belum tersedia.',
                    ),
                  const SizedBox(height: 26),
                  SectionHeading(
                    title: 'Jadwal Makanmu',
                    subtitle: mealPlans.isEmpty
                        ? 'Rencanakan sahur dan berbuka lebih rapi'
                        : '${mealPlans.length} jadwal tersimpan untuk Ramadan',
                    actionLabel: mealPlans.isNotEmpty ? 'Lihat Semua' : null,
                    onActionTap: mealPlans.isNotEmpty
                        ? () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const MealPlanScreen(),
                              ),
                            );
                          }
                        : null,
                  ),
                  const SizedBox(height: 14),
                  if (mealPlanProvider.isLoading)
                    const AppLoadingState()
                  else if (mealPlanProvider.error != null)
                    _buildInlineError(context, mealPlanProvider.error!)
                  else if (displayedPlans.isEmpty)
                    AppEmptyState(
                      icon: Icons.calendar_month_rounded,
                      title: 'Belum Ada Jadwal Makan',
                      subtitle:
                          'Yuk, atur menu sahur dan berbuka agar Ramadan makin terencana.',
                      actionLabel: 'Buat Jadwal',
                      onAction: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const MealPlanScreen(),
                          ),
                        );
                      },
                    )
                  else
                    ...displayedPlans.asMap().entries.map(
                          (entry) => StaggeredReveal(
                            index: entry.key + 3,
                            child: _buildMealPlanCard(
                              context,
                              entry.value,
                              foods,
                            ),
                          ),
                        ),
                  const SizedBox(height: 26),
                  const SectionHeading(
                    title: 'Jelajahi Inspirasi Menu',
                    subtitle: 'Filter berdasarkan kategori, waktu masak & kesulitan',
                  ),
                  const SizedBox(height: 12),
                  _buildMenuFilterBar(context),
                  const SizedBox(height: 14),
                  if (foodProvider.isLoading)
                    const AppLoadingState()
                  else if (foodProvider.error != null)
                    _buildInlineError(context, foodProvider.error!)
                  else if (filteredFoods.isEmpty)
                    const AppEmptyState(
                      icon: Icons.restaurant_menu_rounded,
                      title: 'Menu Tidak Ditemukan',
                      subtitle:
                          'Coba ubah kombinasi filter kategori, waktu, atau tingkat kesulitan.',
                    )
                  else
                    ...filteredFoods.asMap().entries.map(
                          (entry) => StaggeredReveal(
                            index: entry.key + 4,
                            child: FoodCard(
                              food: entry.value,
                              heroPrefix: 'home_food',
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => FoodDetailScreen(
                                      food: entry.value,
                                      heroTag:
                                          'home_food_${entry.value.id ?? entry.value.name}',
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                  if (recommendedTakjils.isNotEmpty) ...[
                    const SizedBox(height: 22),
                    SectionHeading(
                      title: 'Rekomendasi Takjil',
                      subtitle: 'Jajanan segar pembuka puasa',
                      actionLabel: 'Semua Takjil',
                      onActionTap: () => _goToTab(3, const HuntingScreen()),
                    ),
                    const SizedBox(height: 12),
                    _buildTakjilStrip(context, recommendedTakjils, takjilProvider),
                  ],
                  const SizedBox(height: 22),
                  StaggeredReveal(
                    index: 7,
                    child: _buildChallengeCard(context, questProvider),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      floatingActionButton: PressScale(
        child: FloatingActionButton.extended(
          heroTag: 'homeMealPlanner',
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const MealPlanScreen(),
              ),
            );
          },
          backgroundColor: colors.primary,
          foregroundColor: colors.accent,
          elevation: 6,
          icon: const Icon(Icons.calendar_month_rounded),
          label: const Text(
            'Meal Planner',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: AppColors.white,
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildHeader(BuildContext context, int favoriteCount) {
    final colors = context.appColors;
    final now = DateTime.now();
    final formattedDate = DateFormat('EEEE, d MMMM yyyy', 'id_ID').format(now);

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: colors.softAccent.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.nights_stay_rounded,
                      size: 13,
                      color: colors.primary,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      formattedDate,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: colors.primary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Assalamu’alaikum!',
                style: AppTypography.pageTitle.copyWith(color: colors.primary),
              ),
              const SizedBox(height: 2),
              Text(
                'Mau masak atau berburu takjil apa hari ini?',
                style: AppTypography.bodyMuted.copyWith(
                  color: colors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        PressScale(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Material(
                color: colors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: colors.divider),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const FavoritesScreen(),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Icon(
                      Icons.favorite_rounded,
                      color: colors.primary,
                      size: 24,
                    ),
                  ),
                ),
              ),
              if (favoriteCount > 0)
                Positioned(
                  right: -4,
                  top: -4,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: colors.accent,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: colors.background, width: 1.5),
                    ),
                    child: Text(
                      '$favoriteCount',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: colors.primaryDark,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHeroBanner(BuildContext context) {
    final colors = context.appColors;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: colors.heroGradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: colors.cardShadow,
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const Positioned.fill(
            child: RamadanBannerBackdrop(
              scene: RamadanScene.home,
              opacity: 0.22,
            ),
          ),
          Positioned(
            right: -10,
            top: -10,
            child: FloatingElement(
              offset: 8,
              child: Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colors.accent.withValues(alpha: 0.14),
                  border: Border.all(
                    color: colors.accent.withValues(alpha: 0.28),
                  ),
                ),
                child: Icon(
                  Icons.nightlight_round,
                  color: colors.accent,
                  size: 46,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(22),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: colors.accent.withValues(alpha: 0.22),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'IFTHAR RAMADAN',
                          style: TextStyle(
                            color: colors.accent,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Temukan Rasa Baru,\nNikmati Setiap Momen.',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 21,
                          fontWeight: FontWeight.w700,
                          height: 1.28,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '40+ resep sahur & berbuka, 20 takjil, dan misi Ramadan.',
                        style: TextStyle(
                          color: AppColors.white.withValues(alpha: 0.86),
                          fontSize: 12.5,
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 10,
                        runSpacing: 8,
                        children: [
                          PressScale(
                            child: ElevatedButton.icon(
                              onPressed: () =>
                                  _goToTab(2, const IftarScreen()),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: colors.accent,
                                foregroundColor: colors.primaryDark,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 10,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              icon: const Icon(
                                Icons.restaurant_rounded,
                                size: 17,
                              ),
                              label: const Text('Menu Iftar'),
                            ),
                          ),
                          PressScale(
                            child: OutlinedButton.icon(
                              onPressed: () =>
                                  _goToTab(1, const SahurScreen()),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppColors.white,
                                side: BorderSide(
                                  color: AppColors.white.withValues(alpha: 0.4),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 10,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              icon: const Icon(
                                Icons.wb_twilight_rounded,
                                size: 17,
                              ),
                              label: const Text('Menu Sahur'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                FloatingElement(
                  offset: 6,
                  duration: const Duration(milliseconds: 3200),
                  child: Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: AppColors.white.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: colors.accent.withValues(alpha: 0.45),
                      ),
                    ),
                    child: Icon(
                      Icons.dinner_dining_rounded,
                      color: colors.accent,
                      size: 36,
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

  Widget _buildQuickShortcuts(
    BuildContext context, {
    required FoodProvider foodProvider,
    required int mealCount,
    required int takjilCount,
  }) {
    final colors = context.appColors;
    final shortcuts = [
      (
        label: 'Sahur',
        sub: '${foodProvider.sahurFoods.length} menu',
        icon: Icons.wb_twilight_rounded,
        bg: colors.softAccent.withValues(alpha: 0.45),
        onTap: () => _goToTab(1, const SahurScreen()),
      ),
      (
        label: 'Iftar',
        sub: '${foodProvider.iftarFoods.length} menu',
        icon: Icons.restaurant_rounded,
        bg: colors.accent.withValues(alpha: 0.24),
        onTap: () => _goToTab(2, const IftarScreen()),
      ),
      (
        label: 'Planner',
        sub: '$mealCount jadwal',
        icon: Icons.calendar_month_rounded,
        bg: colors.success.withValues(alpha: 0.16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const MealPlanScreen()),
          );
        },
      ),
      (
        label: 'Hunting',
        sub: '$takjilCount takjil',
        icon: Icons.explore_rounded,
        bg: colors.primary.withValues(alpha: 0.09),
        onTap: () => _goToTab(3, const HuntingScreen()),
      ),
    ];

    return Row(
      children: shortcuts.asMap().entries.map((entry) {
        final item = entry.value;
        final isLast = entry.key == shortcuts.length - 1;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: isLast ? 0 : 10),
            child: PressScale(
              child: Material(
                color: colors.surface,
                borderRadius: BorderRadius.circular(18),
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: item.onTap,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 6,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: colors.divider),
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: item.bg,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            item.icon,
                            color: colors.primary,
                            size: 21,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: colors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.sub,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10.5,
                            color: colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildHuntingProgressCard(
    BuildContext context,
    TakjilProvider provider,
    QuestProvider questProvider,
  ) {
    final colors = context.appColors;
    final points = provider.totalPoints + questProvider.totalQuestPoints;
    final level = LevelHelper.getLevel(points);
    final nextTarget = LevelHelper.getNextTarget(points);
    final progress = LevelHelper.getProgress(points);

    return PressScale(
      child: Material(
        color: colors.surface,
        borderRadius: BorderRadius.circular(22),
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: () => _goToTab(3, const HuntingScreen()),
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: colors.divider),
              boxShadow: colors.softShadow,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: colors.accent.withValues(alpha: 0.22),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.workspace_premium_rounded,
                        color: colors.primary,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Takjil & Quest Progress',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 15.5,
                              color: colors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            level,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: colors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: colors.primary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.stars_rounded,
                            size: 14,
                            color: colors.accent,
                          ),
                          const SizedBox(width: 4),
                          AnimatedCounter(
                            value: points,
                            suffix: ' XP',
                            style: const TextStyle(
                              color: AppColors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                AnimatedProgressBar(
                  value: progress,
                  height: 9,
                  backgroundColor: colors.background,
                  valueColor: colors.accent,
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      '${provider.triedCount} takjil • ${questProvider.completedQuests.length} quest selesai',
                      style: AppTypography.caption.copyWith(
                        color: colors.success,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      points >= 500
                          ? 'Level maksimal'
                          : '$points / $nextTarget XP',
                      style: AppTypography.caption.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHorizontalFoodStrip(
    BuildContext context,
    List<Food> items, {
    required String heroPrefix,
  }) {
    final colors = context.appColors;

    return SizedBox(
      height: 212,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final food = items[index];
          final tag = '${heroPrefix}_${food.id ?? food.name}';
          final isSahur = food.category == 'sahur';

          return PressScale(
            child: SizedBox(
              width: 162,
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
                          food: food,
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
                      boxShadow: colors.softShadow,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FoodImage(
                          imagePath: food.image,
                          title: food.name,
                          category: food.category,
                          width: double.infinity,
                          height: 108,
                          borderRadius: BorderRadius.circular(14),
                          heroTag: tag,
                          iconSize: 30,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 2.5,
                              ),
                              decoration: BoxDecoration(
                                color: isSahur
                                    ? colors.primary.withValues(alpha: 0.08)
                                    : colors.accent.withValues(alpha: 0.22),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                isSahur ? 'Sahur' : 'Iftar',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: colors.primary,
                                ),
                              ),
                            ),
                            const Spacer(),
                            Text(
                              '${food.prepTime} mnt',
                              style: TextStyle(
                                fontSize: 10.5,
                                color: colors.textSecondary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          food.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: colors.primary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          food.estimatedCost,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10.5,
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
    );
  }

  Widget _buildCuratedCategoryChips(BuildContext context) {
    final colors = context.appColors;
    const collections = [
      ('untukmu', 'Untukmu'),
      ('sahur_praktis', 'Sahur Praktis'),
      ('iftar_favorit', 'Iftar Favorit'),
      ('hemat', 'Hemat Anak Kos'),
      ('sehat', 'Sehat & Bergizi'),
      ('keluarga', 'Menu Keluarga'),
      ('spesial', 'Spesial Ramadan'),
      ('cepat', 'Masak Singkat'),
      ('populer', 'Populer'),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: collections.map((opt) {
          final selected = _selectedCuratedKey == opt.$1;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: PressScale(
              child: ChoiceChip(
                label: Text(opt.$2),
                selected: selected,
                onSelected: (_) {
                  setState(() => _selectedCuratedKey = opt.$1);
                },
                labelStyle: TextStyle(
                  fontSize: 12,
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

  Widget _buildMenuFilterBar(BuildContext context) {
    final colors = context.appColors;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          ...[('semua', 'Semua'), ('sahur', 'Sahur'), ('iftar', 'Berbuka')].map(
            (opt) => _filterChip(
              colors,
              label: opt.$2,
              selected: _selectedMenuFilter == opt.$1,
              onTap: () => setState(() => _selectedMenuFilter = opt.$1),
            ),
          ),
          const SizedBox(width: 4),
          _filterChip(
            colors,
            label: '≤ 20 mnt',
            selected: _selectedTimeFilter == 'cepat',
            onTap: () => setState(() {
              _selectedTimeFilter =
                  _selectedTimeFilter == 'cepat' ? 'semua' : 'cepat';
            }),
          ),
          _filterChip(
            colors,
            label: 'Mudah',
            selected: _selectedDifficultyFilter == 'Mudah',
            onTap: () => setState(() {
              _selectedDifficultyFilter =
                  _selectedDifficultyFilter == 'Mudah' ? 'semua' : 'Mudah';
            }),
          ),
          _filterChip(
            colors,
            label: 'Sedang',
            selected: _selectedDifficultyFilter == 'Sedang',
            onTap: () => setState(() {
              _selectedDifficultyFilter =
                  _selectedDifficultyFilter == 'Sedang' ? 'semua' : 'Sedang';
            }),
          ),
        ],
      ),
    );
  }

  Widget _filterChip(
    AppThemeColors colors, {
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: PressScale(
        child: ChoiceChip(
          label: Text(label),
          selected: selected,
          onSelected: (_) => onTap(),
          labelStyle: TextStyle(
            fontSize: 12,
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
  }

  Widget _buildTakjilStrip(
    BuildContext context,
    List<Takjil> takjils,
    TakjilProvider takjilProvider,
  ) {
    final colors = context.appColors;

    return SizedBox(
      height: 185,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: takjils.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final takjil = takjils[index];
          final isTried =
              takjil.id != null && takjilProvider.isTried(takjil.id!);

          return PressScale(
            child: SizedBox(
              width: 150,
              child: Material(
                color: colors.surface,
                borderRadius: BorderRadius.circular(20),
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TakjilDetailScreen(takjil: takjil),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isTried
                            ? colors.success.withValues(alpha: 0.6)
                            : colors.divider,
                      ),
                      boxShadow: colors.softShadow,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FoodImage(
                          imagePath: takjil.image,
                          title: takjil.name,
                          category: takjil.category,
                          width: double.infinity,
                          height: 100,
                          borderRadius: BorderRadius.circular(14),
                          heroTag: 'home_takjil_${takjil.id ?? takjil.name}',
                          isTakjil: true,
                          iconSize: 28,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          takjil.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: colors.primary,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Row(
                          children: [
                            Icon(
                              Icons.stars_rounded,
                              size: 13,
                              color: colors.accent,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              '+${takjil.points} XP',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: colors.primary,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              isTried ? 'Dicoba' : takjil.category,
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w600,
                                color: isTried
                                    ? colors.success
                                    : colors.textSecondary,
                              ),
                            ),
                          ],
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
    );
  }

  Widget _buildMealPlanCard(
    BuildContext context,
    MealPlan plan,
    List<Food> foods,
  ) {
    final colors = context.appColors;
    final matchingFoods = foods.where((food) => food.id == plan.foodId).toList();
    final foodName = matchingFoods.isNotEmpty
        ? matchingFoods.first.name
        : 'Menu tidak ditemukan';

    final isSahur = plan.mealType == 'sahur';
    final date = DateTime.tryParse(plan.mealDate);
    final dateText = date != null
        ? DateFormat('EEEE, d MMM yyyy', 'id_ID').format(date)
        : plan.mealDate;

    final today = DateTime.now();
    final isToday = date != null &&
        date.year == today.year &&
        date.month == today.month &&
        date.day == today.day;

    return PressScale(
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isToday ? colors.accent : colors.divider,
            width: isToday ? 1.5 : 1,
          ),
          boxShadow: colors.softShadow,
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () {
              if (date == null) return;
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => MealPlanScreen(initialSelectedDate: date),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 56,
                    decoration: BoxDecoration(
                      color: isSahur
                          ? colors.primary.withValues(alpha: 0.08)
                          : colors.accent.withValues(alpha: 0.22),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(
                      isSahur
                          ? Icons.wb_twilight_rounded
                          : Icons.wb_sunny_rounded,
                      color: colors.primary,
                      size: 26,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              isSahur ? 'Jadwal Sahur' : 'Jadwal Iftar',
                              style: AppTypography.caption.copyWith(
                                fontWeight: FontWeight.w600,
                                color: colors.textSecondary,
                              ),
                            ),
                            if (isToday) ...[
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 7,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: colors.accent.withValues(alpha: 0.25),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  'HARI INI',
                                  style: TextStyle(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w800,
                                    color: colors.primary,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          foodName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.cardTitle.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          dateText,
                          style: AppTypography.caption.copyWith(
                            color: colors.textSecondary,
                          ),
                        ),
                        if (plan.notes.isNotEmpty) ...[
                          const SizedBox(height: 3),
                          Text(
                            plan.notes,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.caption.copyWith(
                              fontStyle: FontStyle.italic,
                              color: colors.textSecondary,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: colors.primary,
                    size: 22,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildChallengeCard(
    BuildContext context,
    QuestProvider questProvider,
  ) {
    final colors = context.appColors;

    return PressScale(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const QuestScreen()),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  colors.accent.withValues(alpha: 0.28),
                  colors.softAccent.withValues(alpha: 0.35),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: colors.accent.withValues(alpha: 0.55),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: colors.primary,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    Icons.emoji_events_rounded,
                    color: colors.accent,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Quest & Tantangan Ramadan',
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                          color: colors.primary,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${questProvider.completedQuests.length} dari ${questProvider.quests.length} misi selesai • Raih bonus XP!',
                        style: AppTypography.bodyMuted.copyWith(
                          fontSize: 12,
                          color: colors.textPrimary.withValues(alpha: 0.85),
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                  color: colors.primary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInlineError(BuildContext context, String message) {
    final colors = context.appColors;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.error.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline_rounded, color: colors.error),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: TextStyle(color: colors.error, fontSize: 12.5),
            ),
          ),
        ],
      ),
    );
  }
}
