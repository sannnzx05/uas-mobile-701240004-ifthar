import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

class FoodImage extends StatelessWidget {
  final String imagePath;
  final String title;
  final String category;
  final double? width;
  final double? height;
  final BorderRadius borderRadius;
  final String? heroTag;
  final bool isTakjil;
  final double iconSize;

  const FoodImage({
    super.key,
    required this.imagePath,
    required this.title,
    required this.category,
    this.width,
    this.height,
    this.borderRadius = const BorderRadius.all(Radius.circular(16)),
    this.heroTag,
    this.isTakjil = false,
    this.iconSize = 34,
  });

  @override
  Widget build(BuildContext context) {
    final trimmed = imagePath.trim();

    Widget imageContent;
    if (trimmed.isEmpty) {
      imageContent = _CulinaryFallback(
        category: category,
        isTakjil: isTakjil,
        iconSize: iconSize,
      );
    } else if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
      imageContent = Image.network(
        trimmed,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _CulinaryFallback(
          category: category,
          isTakjil: isTakjil,
          iconSize: iconSize,
        ),
      );
    } else {
      imageContent = Image.asset(
        trimmed,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _CulinaryFallback(
          category: category,
          isTakjil: isTakjil,
          iconSize: iconSize,
        ),
      );
    }

    final clipped = ClipRRect(
      borderRadius: borderRadius,
      child: SizedBox(
        width: width,
        height: height,
        child: imageContent,
      ),
    );

    if (heroTag == null || heroTag!.isEmpty) {
      return clipped;
    }

    return Hero(
      tag: heroTag!,
      child: Material(
        color: Colors.transparent,
        child: clipped,
      ),
    );
  }
}

class _CulinaryFallback extends StatelessWidget {
  final String category;
  final bool isTakjil;
  final double iconSize;

  const _CulinaryFallback({
    required this.category,
    required this.isTakjil,
    required this.iconSize,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final lowerCat = category.toLowerCase();

    final icon = isTakjil
        ? Icons.bakery_dining_rounded
        : (lowerCat == 'sahur'
            ? Icons.breakfast_dining_rounded
            : Icons.restaurant_rounded);

    return Container(
      decoration: BoxDecoration(
        gradient: colors.heroGradient,
      ),
      child: Center(
        child: Container(
          padding: EdgeInsets.all(iconSize * 0.35),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: colors.background.withValues(alpha: 0.14),
            border: Border.all(
              color: colors.accent.withValues(alpha: 0.45),
              width: 1.2,
            ),
          ),
          child: Icon(
            icon,
            size: iconSize,
            color: colors.accent,
          ),
        ),
      ),
    );
  }
}
