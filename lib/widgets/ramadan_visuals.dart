import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

/// Subtle Islamic geometric & skyline decorations tailored per page & active theme.
enum RamadanScene {
  home,
  sahur,
  iftar,
  hunting,
  planner,
  achievement,
}

class RamadanBannerBackdrop extends StatelessWidget {
  final RamadanScene scene;
  final double opacity;

  const RamadanBannerBackdrop({
    super.key,
    required this.scene,
    this.opacity = 0.2,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return IgnorePointer(
      child: CustomPaint(
        painter: _RamadanScenePainter(
          scene: scene,
          accentColor: colors.accent.withValues(alpha: opacity),
          softColor: colors.softAccent.withValues(alpha: opacity * 0.85),
          secondaryColor:
              colors.secondaryAccent.withValues(alpha: opacity * 0.9),
          isMaghrib: colors.themeType == AppThemeType.maghrib,
          isSenja: colors.themeType == AppThemeType.senja,
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _RamadanScenePainter extends CustomPainter {
  final RamadanScene scene;
  final Color accentColor;
  final Color softColor;
  final Color secondaryColor;
  final bool isMaghrib;
  final bool isSenja;

  _RamadanScenePainter({
    required this.scene,
    required this.accentColor,
    required this.softColor,
    required this.secondaryColor,
    required this.isMaghrib,
    required this.isSenja,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final accentPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill;

    final softPaint = Paint()
      ..color = softColor
      ..style = PaintingStyle.fill;

    // Stars for night / sahur / maghrib / achievement
    if (scene == RamadanScene.sahur ||
        scene == RamadanScene.home ||
        scene == RamadanScene.achievement ||
        isMaghrib) {
      _drawStar(canvas, Offset(size.width * 0.72, size.height * 0.22), 5, accentPaint);
      _drawStar(canvas, Offset(size.width * 0.84, size.height * 0.14), 3.5, softPaint);
      _drawStar(canvas, Offset(size.width * 0.62, size.height * 0.15), 3, softPaint);
    }

    switch (scene) {
      case RamadanScene.home:
        _drawMosqueSilhouette(canvas, size, accentPaint);
        _drawLantern(
          canvas,
          Offset(size.width * 0.9, 0),
          size.height * 0.34,
          accentPaint,
        );
        break;
      case RamadanScene.sahur:
        // Pre-dawn rising sun glow + mosque dome
        canvas.drawCircle(
          Offset(size.width * 0.85, size.height * 0.88),
          size.height * 0.42,
          softPaint,
        );
        _drawCrescent(
          canvas,
          Offset(size.width * 0.82, size.height * 0.3),
          18,
          accentPaint,
        );
        break;
      case RamadanScene.iftar:
        // Sunset arc + hanging lantern
        final sunPaint = Paint()
          ..color = secondaryColor
          ..style = PaintingStyle.fill;
        canvas.drawCircle(
          Offset(size.width * 0.84, size.height * 0.85),
          size.height * 0.44,
          sunPaint,
        );
        _drawMosqueSilhouette(canvas, size, accentPaint);
        _drawLantern(
          canvas,
          Offset(size.width * 0.72, 0),
          size.height * 0.38,
          accentPaint,
        );
        break;
      case RamadanScene.hunting:
        // Palm tree silhouette + festive lantern
        _drawPalmTree(
          canvas,
          Offset(size.width * 0.88, size.height),
          size.height * 0.85,
          accentPaint,
        );
        _drawLantern(
          canvas,
          Offset(size.width * 0.73, 0),
          size.height * 0.36,
          softPaint,
        );
        break;
      case RamadanScene.planner:
        _drawGeometricArch(canvas, size, accentPaint);
        break;
      case RamadanScene.achievement:
        _drawStar(canvas, Offset(size.width * 0.9, size.height * 0.45), 11, accentPaint);
        _drawCrescent(
          canvas,
          Offset(size.width * 0.78, size.height * 0.32),
          16,
          softPaint,
        );
        break;
    }

    if (isSenja && scene != RamadanScene.hunting) {
      _drawPalmTree(
        canvas,
        Offset(size.width * 0.93, size.height),
        size.height * 0.65,
        softPaint,
      );
    }
  }

  void _drawMosqueSilhouette(Canvas canvas, Size size, Paint paint) {
    final baseY = size.height;
    final rightX = size.width * 0.95;
    final domeCenterX = rightX - 64;

    // Main hall
    canvas.drawRect(
      Rect.fromLTRB(domeCenterX - 44, baseY - 34, domeCenterX + 44, baseY),
      paint,
    );
    // Central dome
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(domeCenterX, baseY - 34),
        width: 56,
        height: 52,
      ),
      math.pi,
      math.pi,
      true,
      paint,
    );
    // Minaret
    canvas.drawRect(
      Rect.fromLTRB(rightX - 18, baseY - 68, rightX - 6, baseY),
      paint,
    );
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(rightX - 12, baseY - 68),
        width: 14,
        height: 18,
      ),
      math.pi,
      math.pi,
      true,
      paint,
    );
  }

  void _drawPalmTree(
    Canvas canvas,
    Offset base,
    double height,
    Paint paint,
  ) {
    final trunkPaint = Paint()
      ..color = paint.color
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final top = Offset(base.dx - 10, base.dy - height);
    final trunk = Path()
      ..moveTo(base.dx, base.dy)
      ..quadraticBezierTo(base.dx + 6, base.dy - height * 0.5, top.dx, top.dy);
    canvas.drawPath(trunk, trunkPaint);

    final frondPaint = Paint()
      ..color = paint.color
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    for (final angle in [-2.6, -2.0, -1.0, -0.4, 0.2]) {
      final end = Offset(
        top.dx + math.cos(angle) * (height * 0.42),
        top.dy + math.sin(angle) * (height * 0.34) + 12,
      );
      final ctrl = Offset(
        (top.dx + end.dx) / 2,
        top.dy - 14,
      );
      final leaf = Path()
        ..moveTo(top.dx, top.dy)
        ..quadraticBezierTo(ctrl.dx, ctrl.dy, end.dx, end.dy);
      canvas.drawPath(leaf, frondPaint);
    }
  }

  void _drawLantern(Canvas canvas, Offset top, double length, Paint paint) {
    final cordPaint = Paint()
      ..color = paint.color
      ..strokeWidth = 1.6;
    final bodyTop = top.dy + length * 0.42;
    canvas.drawLine(top, Offset(top.dx, bodyTop), cordPaint);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(top.dx, bodyTop + 13),
          width: 18,
          height: 24,
        ),
        const Radius.circular(6),
      ),
      paint,
    );
  }

  void _drawCrescent(
    Canvas canvas,
    Offset center,
    double radius,
    Paint paint,
  ) {
    final outer = Path()
      ..addOval(Rect.fromCircle(center: center, radius: radius));
    final inner = Path()
      ..addOval(
        Rect.fromCircle(
          center: Offset(center.dx + radius * 0.38, center.dy - radius * 0.14),
          radius: radius * 0.82,
        ),
      );
    final crescent = Path.combine(PathOperation.difference, outer, inner);
    canvas.drawPath(crescent, paint);
  }

  void _drawStar(Canvas canvas, Offset center, double radius, Paint paint) {
    final path = Path();
    for (var i = 0; i < 8; i++) {
      final r = i.isEven ? radius : radius * 0.4;
      final a = (i * math.pi) / 4;
      final pt = Offset(
        center.dx + math.cos(a) * r,
        center.dy + math.sin(a) * r,
      );
      if (i == 0) {
        path.moveTo(pt.dx, pt.dy);
      } else {
        path.lineTo(pt.dx, pt.dy);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawGeometricArch(Canvas canvas, Size size, Paint paint) {
    final stroke = Paint()
      ..color = paint.color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawCircle(
      Offset(size.width * 0.9, size.height * 0.5),
      size.height * 0.45,
      stroke,
    );
    canvas.drawCircle(
      Offset(size.width * 0.9, size.height * 0.5),
      size.height * 0.3,
      stroke,
    );
  }

  @override
  bool shouldRepaint(covariant _RamadanScenePainter oldDelegate) {
    return oldDelegate.scene != scene ||
        oldDelegate.accentColor != accentColor ||
        oldDelegate.isMaghrib != isMaghrib ||
        oldDelegate.isSenja != isSenja;
  }
}

/// Decorative palm/crescent emblem for empty states so illustrations match theme.
class RamadanEmblem extends StatelessWidget {
  final IconData icon;
  final double size;

  const RamadanEmblem({
    super.key,
    required this.icon,
    this.size = 76,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return SizedBox(
      width: size + 24,
      height: size + 12,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            right: 4,
            top: 2,
            child: Icon(
              Icons.auto_awesome_rounded,
              size: 16,
              color: colors.accent.withValues(alpha: 0.75),
            ),
          ),
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: colors.softAccent.withValues(alpha: 0.35),
              shape: BoxShape.circle,
              border: Border.all(
                color: colors.accent.withValues(alpha: 0.4),
              ),
            ),
            child: Icon(
              icon,
              size: size * 0.48,
              color: colors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
