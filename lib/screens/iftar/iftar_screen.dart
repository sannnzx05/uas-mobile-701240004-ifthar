import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/food_provider.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_theme.dart';
import '../../widgets/animations.dart';
import '../../widgets/app_components.dart';
import '../../widgets/food_card.dart';
import '../../widgets/ramadan_visuals.dart';
import '../food_detail_screen.dart';

class IftarScreen extends StatefulWidget {
  const IftarScreen({super.key});

  @override
  State<IftarScreen> createState() => _IftarScreenState();
}

class _IftarScreenState extends State<IftarScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  String _selectedFilter = 'semua';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Consumer<FoodProvider>(
          builder: (context, foodProvider, child) {
            if (foodProvider.isLoading) {
              return const AppLoadingState(message: 'Memuat menu berbuka...');
            }

            if (foodProvider.error != null) {
              return AppErrorState(
                title: 'Gagal Memuat Menu',
                message: foodProvider.error ?? 'Terjadi kesalahan.',
                onRetry: foodProvider.loadFoods,
              );
            }

            final allFoods = foodProvider.iftarFoods;
            final q = _query.trim().toLowerCase();
            final foods = allFoods.where((f) {
              final matchesQuery = q.isEmpty ||
                  f.name.toLowerCase().contains(q) ||
                  f.description.toLowerCase().contains(q) ||
                  f.ingredients.toLowerCase().contains(q);
              if (!matchesQuery) return false;
              return switch (_selectedFilter) {
                'cepat' => f.prepTime <= 25,
                'spesial' => f.hasTag('spesial'),
                'berkuah' => f.hasTag('berkuah'),
                'tradisional' => f.hasTag('tradisional'),
                _ => true,
              };
            }).toList();

            return RefreshIndicator(
              color: colors.primary,
              onRefresh: foodProvider.loadFoods,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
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
                                  Icons.wb_sunny_rounded,
                                  size: 14,
                                  color: colors.primary,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  'WAKTU BERBUKA',
                                  style: TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.8,
                                    color: colors.primary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Menu Iftar',
                            style: AppTypography.pageTitle.copyWith(
                              color: colors.primary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Sajian istimewa untuk berbuka puasa bersama keluarga dan sahabat.',
                            style: AppTypography.bodyMuted.copyWith(
                              color: colors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 18),
                          _buildIftarBanner(context, allFoods.length),
                          const SizedBox(height: 16),
                          TextField(
                            controller: _searchController,
                            onChanged: (value) => setState(() => _query = value),
                            decoration: InputDecoration(
                              hintText: 'Cari menu atau bahan berbuka...',
                              prefixIcon: Icon(
                                Icons.search_rounded,
                                color: colors.primary,
                              ),
                              suffixIcon: _query.isNotEmpty
                                  ? IconButton(
                                      icon: Icon(
                                        Icons.close_rounded,
                                        color: colors.textSecondary,
                                      ),
                                      onPressed: () {
                                        _searchController.clear();
                                        setState(() => _query = '');
                                      },
                                    )
                                  : null,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildFilterChips(colors),
                          const SizedBox(height: 18),
                          SectionHeading(
                            title: 'Rekomendasi Berbuka',
                            subtitle: '${foods.length} menu tersedia',
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (foods.isEmpty)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                        child: Center(
                          child: AppEmptyState(
                            icon: Icons.dinner_dining_rounded,
                            title: (_query.isNotEmpty || _selectedFilter != 'semua')
                                ? 'Menu Tidak Ditemukan'
                                : 'Belum Ada Menu Iftar',
                            subtitle: (_query.isNotEmpty || _selectedFilter != 'semua')
                                ? 'Coba ubah kata kunci atau filter menu berbuka.'
                                : 'Inspirasi hidangan berbuka akan muncul di sini.',
                          ),
                        ),
                      ),
                    )
                  else
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final food = foods[index];
                            return StaggeredReveal(
                              index: index,
                              child: FoodCard(
                                food: food,
                                heroPrefix: 'iftar_food',
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => FoodDetailScreen(
                                        food: food,
                                        heroTag:
                                            'iftar_food_${food.id ?? food.name}',
                                      ),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                          childCount: foods.length,
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildFilterChips(AppThemeColors colors) {
    const options = [
      ('semua', 'Semua'),
      ('cepat', 'Cepat ≤25 mnt'),
      ('spesial', 'Spesial'),
      ('berkuah', 'Berkuah'),
      ('tradisional', 'Tradisional'),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: options.map((opt) {
          final selected = _selectedFilter == opt.$1;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: PressScale(
              child: ChoiceChip(
                label: Text(opt.$2),
                selected: selected,
                onSelected: (_) => setState(() => _selectedFilter = opt.$1),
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

  Widget _buildIftarBanner(BuildContext context, int totalCount) {
    final colors = context.appColors;

    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: colors.heroGradient,
        borderRadius: BorderRadius.circular(22),
        boxShadow: colors.cardShadow,
      ),
      child: Stack(
        children: [
          const Positioned.fill(
            child: RamadanBannerBackdrop(
              scene: RamadanScene.iftar,
              opacity: 0.25,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Saatnya Berbuka!',
                        style: TextStyle(
                          color: colors.accent,
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Awali dengan yang hangat dan manis dari $totalCount hidangan pilihan.',
                        style: TextStyle(
                          color: AppColors.white.withValues(alpha: 0.9),
                          fontSize: 12.5,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: colors.softAccent.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: colors.accent.withValues(alpha: 0.45),
                    ),
                  ),
                  child: Icon(
                    Icons.dinner_dining_rounded,
                    color: colors.accent,
                    size: 32,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
