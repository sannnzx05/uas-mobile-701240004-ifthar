import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/food_provider.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_theme.dart';
import '../../widgets/animations.dart';
import '../../widgets/app_components.dart';
import '../../widgets/food_card.dart';
import '../food_detail_screen.dart';

class IftarScreen extends StatefulWidget {
  const IftarScreen({super.key});

  @override
  State<IftarScreen> createState() => _IftarScreenState();
}

class _IftarScreenState extends State<IftarScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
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
            final foods = q.isEmpty
                ? allFoods
                : allFoods
                    .where((f) =>
                        f.name.toLowerCase().contains(q) ||
                        f.description.toLowerCase().contains(q) ||
                        f.ingredients.toLowerCase().contains(q))
                    .toList();

            return RefreshIndicator(
              color: AppColors.burgundy,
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
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.gold.withValues(alpha: 0.22),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.wb_sunny_rounded,
                                      size: 14,
                                      color: AppColors.burgundy,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      'WAKTU BERBUKA',
                                      style: TextStyle(
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 0.8,
                                        color: AppColors.burgundy,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Menu Iftar',
                            style: AppTypography.pageTitle,
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Sajian istimewa untuk berbuka puasa bersama keluarga dan sahabat.',
                            style: AppTypography.bodyMuted,
                          ),
                          const SizedBox(height: 18),
                          _buildIftarBanner(allFoods.length),
                          const SizedBox(height: 18),
                          TextField(
                            controller: _searchController,
                            onChanged: (value) => setState(() => _query = value),
                            decoration: InputDecoration(
                              hintText: 'Cari menu atau bahan berbuka...',
                              prefixIcon: const Icon(
                                Icons.search_rounded,
                                color: AppColors.burgundy,
                              ),
                              suffixIcon: _query.isNotEmpty
                                  ? IconButton(
                                      icon: const Icon(
                                        Icons.close_rounded,
                                        color: AppColors.textSecondary,
                                      ),
                                      onPressed: () {
                                        _searchController.clear();
                                        setState(() => _query = '');
                                      },
                                    )
                                  : null,
                            ),
                          ),
                          const SizedBox(height: 20),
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
                            title: _query.isNotEmpty
                                ? 'Menu Tidak Ditemukan'
                                : 'Belum Ada Menu Iftar',
                            subtitle: _query.isNotEmpty
                                ? 'Coba kata kunci lain untuk menemukan menu berbuka.'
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

  Widget _buildIftarBanner(int totalCount) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.burgundy, Color(0xFF6B323D)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: AppColors.cardShadow,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Saatnya Berbuka!',
                  style: TextStyle(
                    color: AppColors.gold,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Awali dengan yang hangat dan manis dari $totalCount hidangan pilihan.',
                  style: TextStyle(
                    color: AppColors.cream.withValues(alpha: 0.9),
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
              color: AppColors.softPink.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: AppColors.gold.withValues(alpha: 0.45),
              ),
            ),
            child: const Icon(
              Icons.dinner_dining_rounded,
              color: AppColors.gold,
              size: 32,
            ),
          ),
        ],
      ),
    );
  }
}
