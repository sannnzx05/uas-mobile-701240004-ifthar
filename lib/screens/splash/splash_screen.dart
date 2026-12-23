import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../main_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _entranceController;
  late final AnimationController _ambientController;

  // Stage 1: Background & stars
  late final Animation<double> _bgGlowFade;
  late final Animation<double> _starsFade;

  // Stage 2: Ramadan atmosphere (crescent, mosque, lanterns)
  late final Animation<double> _crescentFade;
  late final Animation<double> _crescentScale;
  late final Animation<double> _mosqueFade;
  late final Animation<Offset> _mosqueSlide;
  late final Animation<double> _lanternFade;

  // Stage 3: App Icon entrance
  late final Animation<double> _iconFade;
  late final Animation<double> _iconScale;
  late final Animation<double> _iconHaloFade;

  // Stage 4: Branding
  late final Animation<double> _brandFade;
  late final Animation<Offset> _brandSlide;
  late final Animation<double> _taglineFade;
  late final Animation<Offset> _taglineSlide;

  bool _navigated = false;

  @override
  void initState() {
    super.initState();

    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3100),
    );

    _ambientController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    )..repeat(reverse: true);

    // Stage 1 (0.00 - 0.30)
    _bgGlowFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.0, 0.30, curve: Curves.easeOut),
    );
    _starsFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.08, 0.38, curve: Curves.easeOut),
    );

    // Stage 2 (0.16 - 0.62)
    _crescentFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.16, 0.48, curve: Curves.easeOut),
    );
    _crescentScale = Tween<double>(begin: 0.68, end: 1.0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.16, 0.52, curve: Curves.easeOutBack),
      ),
    );
    _mosqueFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.22, 0.58, curve: Curves.easeOut),
    );
    _mosqueSlide = Tween<Offset>(
      begin: const Offset(0, 0.35),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.22, 0.60, curve: Curves.easeOutCubic),
      ),
    );
    _lanternFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.26, 0.58, curve: Curves.easeOut),
    );

    // Stage 3 (0.36 - 0.72)
    _iconHaloFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.36, 0.68, curve: Curves.easeOut),
    );
    _iconFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.38, 0.64, curve: Curves.easeOut),
    );
    _iconScale = Tween<double>(begin: 0.55, end: 1.0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.38, 0.72, curve: Curves.easeOutBack),
      ),
    );

    // Stage 4 (0.58 - 0.90)
    _brandFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.58, 0.80, curve: Curves.easeOut),
    );
    _brandSlide = Tween<Offset>(
      begin: const Offset(0, 0.28),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.58, 0.82, curve: Curves.easeOutCubic),
      ),
    );
    _taglineFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.68, 0.90, curve: Curves.easeOut),
    );
    _taglineSlide = Tween<Offset>(
      begin: const Offset(0, 0.32),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.68, 0.90, curve: Curves.easeOutCubic),
      ),
    );

    _entranceController.addStatusListener(_handleAnimationStatus);
    _entranceController.forward();
  }

  void _handleAnimationStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed && !_navigated && mounted) {
      _navigateToMain();
    }
  }

  void _navigateToMain() {
    if (_navigated || !mounted) return;
    _navigated = true;

    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 520),
        pageBuilder: (context, animation, secondaryAnimation) {
          return const MainScreen();
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: child,
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _entranceController.removeStatusListener(_handleAnimationStatus);
    _entranceController.dispose();
    _ambientController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isCompact = size.height < 640;
    final iconBoxSize = isCompact ? 104.0 : 122.0;

    return Scaffold(
      backgroundColor: AppColors.burgundyDark,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Stage 1: Burgundy dark base + radial warm center glow
          FadeTransition(
            opacity: _bgGlowFade,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0, -0.08),
                  radius: 1.05,
                  colors: [
                    AppColors.burgundy,
                    AppColors.burgundyDark,
                    const Color(0xFF240D13),
                  ],
                  stops: const [0.0, 0.58, 1.0],
                ),
              ),
              child: const SizedBox.expand(),
            ),
          ),

          // Stage 1 & 2: Subtle twinkling starfield
          FadeTransition(
            opacity: _starsFade,
            child: AnimatedBuilder(
              animation: _ambientController,
              builder: (context, _) {
                return CustomPaint(
                  painter: _StarfieldPainter(
                    twinkle: _ambientController.value,
                  ),
                  child: const SizedBox.expand(),
                );
              },
            ),
          ),

          // Stage 2: Swaying lanterns at top corners
          SafeArea(
            child: FadeTransition(
              opacity: _lanternFade,
              child: AnimatedBuilder(
                animation: _ambientController,
                builder: (context, _) {
                  final swayLeft =
                      math.sin(_ambientController.value * math.pi) * 0.04;
                  final swayRight =
                      -math.sin(_ambientController.value * math.pi) * 0.035;
                  final floatY =
                      math.cos(_ambientController.value * math.pi) * 4;

                  return Stack(
                    children: [
                      Positioned(
                        left: 24,
                        top: 0,
                        child: Transform.translate(
                          offset: Offset(0, floatY),
                          child: Transform.rotate(
                            alignment: Alignment.topCenter,
                            angle: swayLeft,
                            child: const _SplashLantern(cordHeight: 54),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 26,
                        top: 0,
                        child: Transform.translate(
                          offset: Offset(0, -floatY * 0.7),
                          child: Transform.rotate(
                            alignment: Alignment.topCenter,
                            angle: swayRight,
                            child: const _SplashLantern(cordHeight: 38),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),

          // Stage 2: Mosque silhouette rising softly at bottom
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: FadeTransition(
              opacity: _mosqueFade,
              child: SlideTransition(
                position: _mosqueSlide,
                child: SizedBox(
                  height: (size.height * 0.24).clamp(130.0, 210.0),
                  child: CustomPaint(
                    painter: _MosqueSilhouettePainter(),
                    child: const SizedBox.expand(),
                  ),
                ),
              ),
            ),
          ),

          // Center Composition: Crescent + App Icon + Branding
          SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Stage 2: Golden Crescent Moon above emblem
                    FadeTransition(
                      opacity: _crescentFade,
                      child: ScaleTransition(
                        scale: _crescentScale,
                        child: Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.gold.withValues(alpha: 0.35),
                                blurRadius: 22,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: CustomPaint(
                            painter: _CrescentMoonPainter(),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: isCompact ? 16 : 22),

                    // Stage 3: Soft halo + App Icon entrance
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        FadeTransition(
                          opacity: _iconHaloFade,
                          child: AnimatedBuilder(
                            animation: _ambientController,
                            builder: (context, _) {
                              final pulse =
                                  1.0 + (_ambientController.value * 0.06);
                              return Transform.scale(
                                scale: pulse,
                                child: Container(
                                  width: iconBoxSize + 44,
                                  height: iconBoxSize + 44,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: RadialGradient(
                                      colors: [
                                        AppColors.gold.withValues(alpha: 0.32),
                                        AppColors.softPink
                                            .withValues(alpha: 0.12),
                                        Colors.transparent,
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        FadeTransition(
                          opacity: _iconFade,
                          child: ScaleTransition(
                            scale: _iconScale,
                            child: Container(
                              width: iconBoxSize,
                              height: iconBoxSize,
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: AppColors.cream.withValues(alpha: 0.08),
                                borderRadius: BorderRadius.circular(32),
                                border: Border.all(
                                  color: AppColors.gold.withValues(alpha: 0.65),
                                  width: 1.6,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color:
                                        AppColors.gold.withValues(alpha: 0.25),
                                    blurRadius: 26,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(26),
                                child: Image.asset(
                                  'assets/icons/app_icon.png',
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, _, _) {
                                    return Container(
                                      color: AppColors.burgundy,
                                      child: const Icon(
                                        Icons.restaurant_menu_rounded,
                                        color: AppColors.gold,
                                        size: 54,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: isCompact ? 20 : 28),

                    // Stage 4: Brand Name & Tagline
                    FadeTransition(
                      opacity: _brandFade,
                      child: SlideTransition(
                        position: _brandSlide,
                        child: Column(
                          children: [
                            const Text(
                              'IFTHAR',
                              style: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 6,
                                color: AppColors.cream,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              width: 56,
                              height: 2.5,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Colors.transparent,
                                    AppColors.gold,
                                    Colors.transparent,
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    FadeTransition(
                      opacity: _taglineFade,
                      child: SlideTransition(
                        position: _taglineSlide,
                        child: Text(
                          'Make Your Ramadan More Meaningful',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.5,
                            color: AppColors.gold.withValues(alpha: 0.95),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: isCompact ? 28 : 48),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SplashLantern extends StatelessWidget {
  final double cordHeight;

  const _SplashLantern({required this.cordHeight});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 1.5,
          height: cordHeight,
          color: AppColors.gold.withValues(alpha: 0.55),
        ),
        Container(
          width: 22,
          height: 30,
          decoration: BoxDecoration(
            color: AppColors.gold.withValues(alpha: 0.22),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: AppColors.gold.withValues(alpha: 0.78),
              width: 1.4,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.gold.withValues(alpha: 0.28),
                blurRadius: 14,
              ),
            ],
          ),
          child: Center(
            child: Container(
              width: 8,
              height: 14,
              decoration: BoxDecoration(
                color: AppColors.cream.withValues(alpha: 0.85),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _CrescentMoonPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.42;

    final outer = Path()
      ..addOval(Rect.fromCircle(center: center, radius: radius));
    final inner = Path()
      ..addOval(
        Rect.fromCircle(
          center: Offset(center.dx + radius * 0.42, center.dy - radius * 0.14),
          radius: radius * 0.84,
        ),
      );
    final crescent = Path.combine(PathOperation.difference, outer, inner);

    final paint = Paint()
      ..color = AppColors.gold
      ..style = PaintingStyle.fill;
    canvas.drawPath(crescent, paint);

    // Small star beside crescent
    final starCenter = Offset(center.dx + radius * 0.52, center.dy - radius * 0.3);
    final starPaint = Paint()..color = AppColors.cream;
    final star = Path();
    for (var i = 0; i < 8; i++) {
      final r = i.isEven ? 4.5 : 1.8;
      final a = (i * math.pi) / 4;
      final pt = Offset(
        starCenter.dx + math.cos(a) * r,
        starCenter.dy + math.sin(a) * r,
      );
      if (i == 0) {
        star.moveTo(pt.dx, pt.dy);
      } else {
        star.lineTo(pt.dx, pt.dy);
      }
    }
    star.close();
    canvas.drawPath(star, starPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _StarfieldPainter extends CustomPainter {
  final double twinkle;

  _StarfieldPainter({required this.twinkle});

  static const List<Offset> _starPositions = [
    Offset(0.14, 0.16),
    Offset(0.28, 0.10),
    Offset(0.46, 0.13),
    Offset(0.68, 0.09),
    Offset(0.84, 0.18),
    Offset(0.10, 0.32),
    Offset(0.88, 0.34),
    Offset(0.22, 0.45),
    Offset(0.78, 0.48),
    Offset(0.16, 0.62),
    Offset(0.85, 0.64),
    Offset(0.36, 0.24),
    Offset(0.62, 0.23),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    for (var i = 0; i < _starPositions.length; i++) {
      final pos = _starPositions[i];
      final phase = ((twinkle + (i * 0.17)) % 1.0);
      final alpha = 0.25 + (math.sin(phase * math.pi) * 0.65);
      final radius = i.isEven ? 2.1 : 1.5;

      final paint = Paint()
        ..color = (i % 3 == 0 ? AppColors.softPink : AppColors.gold)
            .withValues(alpha: alpha.clamp(0.15, 0.9));

      canvas.drawCircle(
        Offset(pos.dx * size.width, pos.dy * size.height),
        radius,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _StarfieldPainter oldDelegate) {
    return oldDelegate.twinkle != twinkle;
  }
}

class _MosqueSilhouettePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final fillPaint = Paint()
      ..color = AppColors.burgundy.withValues(alpha: 0.45)
      ..style = PaintingStyle.fill;

    final accentStroke = Paint()
      ..color = AppColors.gold.withValues(alpha: 0.26)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    final w = size.width;
    final h = size.height;
    final centerX = w / 2;

    // Base skyline
    canvas.drawRect(Rect.fromLTRB(0, h * 0.62, w, h), fillPaint);

    // Central dome
    final mainDomeRect = Rect.fromCenter(
      center: Offset(centerX, h * 0.62),
      width: w * 0.34,
      height: h * 0.68,
    );
    canvas.drawArc(mainDomeRect, math.pi, math.pi, true, fillPaint);
    canvas.drawArc(mainDomeRect, math.pi, math.pi, false, accentStroke);

    // Side domes
    for (final side in [-1.0, 1.0]) {
      final sideRect = Rect.fromCenter(
        center: Offset(centerX + side * w * 0.23, h * 0.62),
        width: w * 0.16,
        height: h * 0.36,
      );
      canvas.drawArc(sideRect, math.pi, math.pi, true, fillPaint);
      canvas.drawArc(sideRect, math.pi, math.pi, false, accentStroke);
    }

    // Left & right minarets
    for (final minaretX in [w * 0.12, w * 0.88]) {
      final minaretRect = Rect.fromLTRB(
        minaretX - 10,
        h * 0.26,
        minaretX + 10,
        h * 0.65,
      );
      canvas.drawRect(minaretRect, fillPaint);

      final capRect = Rect.fromCenter(
        center: Offset(minaretX, h * 0.26),
        width: 24,
        height: 28,
      );
      canvas.drawArc(capRect, math.pi, math.pi, true, fillPaint);
      canvas.drawArc(capRect, math.pi, math.pi, false, accentStroke);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
