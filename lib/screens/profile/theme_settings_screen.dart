import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/theme_provider.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_theme.dart';
import '../../widgets/animations.dart';
import '../../widgets/ramadan_visuals.dart';

class ThemeSettingsScreen extends StatelessWidget {
  const ThemeSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: const Text('Tema Aplikasi'),
      ),
      body: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
            children: [
              Text(
                'Pilih Nuansa Ramadan',
                style: AppTypography.pageTitle.copyWith(color: colors.primary),
              ),
              const SizedBox(height: 6),
              Text(
                'Ganti tampilan seluruh aplikasi kapan saja. Pilihanmu tersimpan otomatis.',
                style: AppTypography.bodyMuted.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 20),
              ...AppThemeType.values.asMap().entries.map((entry) {
                final type = entry.value;
                final isSelected = themeProvider.themeType == type;
                return StaggeredReveal(
                  index: entry.key,
                  child: _ThemePreviewCard(
                    themeType: type,
                    isSelected: isSelected,
                    onSelect: () => themeProvider.setTheme(type),
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }
}

class _ThemePreviewCard extends StatelessWidget {
  final AppThemeType themeType;
  final bool isSelected;
  final VoidCallback onSelect;

  const _ThemePreviewCard({
    required this.themeType,
    required this.isSelected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final preview = AppThemeColors.forType(themeType);
    final activeColors = context.appColors;

    final scene = switch (themeType) {
      AppThemeType.original => RamadanScene.home,
      AppThemeType.maghrib => RamadanScene.iftar,
      AppThemeType.senja => RamadanScene.hunting,
    };

    final swatches = [
      preview.primary,
      preview.primaryDark,
      preview.background,
      preview.accent,
      preview.secondaryAccent,
      preview.softAccent,
    ];

    return PressScale(
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: activeColors.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isSelected ? activeColors.primary : activeColors.divider,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: activeColors.cardShadow,
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(24),
          child: InkWell(
            borderRadius: BorderRadius.circular(24),
            onTap: onSelect,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Live mini preview banner using that theme's exact palette
                  Container(
                    height: 112,
                    width: double.infinity,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      color: preview.background,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: preview.divider),
                    ),
                    child: Stack(
                      children: [
                        Container(
                          margin: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            gradient: preview.heroGradient,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Stack(
                            children: [
                              Positioned.fill(
                                child: Theme(
                                  data: AppTheme.buildTheme(themeType),
                                  child: RamadanBannerBackdrop(
                                    scene: scene,
                                    opacity: 0.3,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(14),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            'IFTHAR • ${themeType.displayName.toUpperCase()}',
                                            style: TextStyle(
                                              color: preview.accent,
                                              fontSize: 10.5,
                                              fontWeight: FontWeight.w800,
                                              letterSpacing: 1,
                                            ),
                                          ),
                                          const SizedBox(height: 5),
                                          const Text(
                                            'Menikmati Ramadan Penuh Kehangatan',
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              color: AppColors.white,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.all(9),
                                      decoration: BoxDecoration(
                                        color: preview.accent,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Icon(
                                        themeType == AppThemeType.maghrib
                                            ? Icons.nights_stay_rounded
                                            : (themeType == AppThemeType.senja
                                                ? Icons.wb_twilight_rounded
                                                : Icons.restaurant_menu_rounded),
                                        color: preview.primaryDark,
                                        size: 20,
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
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Tema ${themeType.displayName}',
                              style: AppTypography.cardTitle.copyWith(
                                color: activeColors.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              themeType.subtitle,
                              style: AppTypography.bodyMuted.copyWith(
                                fontSize: 12.5,
                                color: activeColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (isSelected)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: activeColors.primary,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.check_rounded,
                                size: 14,
                                color: AppColors.white,
                              ),
                              SizedBox(width: 4),
                              Text(
                                'Aktif',
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        )
                      else
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: activeColors.background,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: activeColors.divider),
                          ),
                          child: Text(
                            'Pilih',
                            style: TextStyle(
                              color: activeColors.primary,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: swatches.map((swatch) {
                      return Container(
                        width: 24,
                        height: 24,
                        margin: const EdgeInsets.only(right: 8),
                        decoration: BoxDecoration(
                          color: swatch,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: activeColors.divider,
                            width: 1.2,
                          ),
                        ),
                      );
                    }).toList(),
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
