import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/favorite_provider.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_theme.dart';
import '../../widgets/animations.dart';
import '../../widgets/app_components.dart';
import '../../widgets/food_card.dart';
import '../../widgets/ramadan_visuals.dart';
import '../food_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: const Text('Menu Favorit'),
      ),
      body: Consumer<FavoriteProvider>(
        builder: (context, favoriteProvider, child) {
          if (favoriteProvider.isLoading) {
            return const AppLoadingState(message: 'Memuat menu favorit...');
          }

          if (favoriteProvider.error != null &&
              favoriteProvider.favoriteFoods.isEmpty) {
            return AppErrorState(
              title: 'Gagal Memuat Favorit',
              message: favoriteProvider.error!,
              onRetry: favoriteProvider.loadFavorites,
            );
          }

          if (favoriteProvider.favoriteFoods.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: AppEmptyState(
                  icon: Icons.favorite_border_rounded,
                  title: 'Belum Ada Menu Favorit',
                  subtitle:
                      'Ketuk ikon hati pada kartu makanan atau halaman detail untuk menyimpan resep favoritmu.',
                ),
              ),
            );
          }

          final foods = favoriteProvider.favoriteFoods;

          return RefreshIndicator(
            color: colors.primary,
            onRefresh: favoriteProvider.loadFavorites,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
              children: [
                Container(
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
                          scene: RamadanScene.home,
                          opacity: 0.2,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(18),
                        child: Row(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: colors.accent.withValues(alpha: 0.22),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Icon(
                                Icons.favorite_rounded,
                                color: colors.accent,
                                size: 26,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Koleksi Menu Favoritmu',
                                    style: TextStyle(
                                      color: AppColors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    '${foods.length} resep tersimpan untuk Ramadan',
                                    style: AppTypography.bodyMuted.copyWith(
                                      color: AppColors.white
                                          .withValues(alpha: 0.85),
                                      fontSize: 12.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                ...foods.asMap().entries.map(
                      (entry) => StaggeredReveal(
                        index: entry.key,
                        child: FoodCard(
                          food: entry.value,
                          heroPrefix: 'fav_food',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => FoodDetailScreen(
                                  food: entry.value,
                                  heroTag:
                                      'fav_food_${entry.value.id ?? entry.value.name}',
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
              ],
            ),
          );
        },
      ),
    );
  }
}
