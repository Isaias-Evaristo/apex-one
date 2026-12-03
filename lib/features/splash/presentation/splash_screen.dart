import 'dart:ui' show lerpDouble;

import 'package:apex_one/features/home/presentation/home_screen.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

// Dimensões e perspectiva das cédulas.
const double noteW = 168;
const double noteH = 92;
const double noteRadius = 8;
const double tilt = -0.52;
const double flatten = 0.55;
const double thickness = 3;
const double gapSpaced = 22;
const double gapFinal = 7;
const double dropDistance = 140;
const double cx = 130;
const double baseY = 150;

// A linha do tempo mantém 3500 pontos, mas é reproduzida em 2800 ms.
const int kTotalMs = 3500;
const int kPlaybackMs = 2800;

// Intervalos da animação em milissegundos.
const int kFirstNoteStartMs = 200;
const int kNoteDelayMs = 120;
const int kNoteFallDurationMs = 750;
const int kCompressStartMs = 1100;
const int kCompressEndMs = 1600;
const int kBandStartMs = 1300;
const int kBandEndMs = 1700;
const int kTitleStartMs = 200;
const int kTitleEndMs = 800;
const int kSloganStartMs = 1200;
const int kSloganEndMs = 1600;
const int kProgressStartMs = 1500;
const int kProgressEndMs = 3500;

// Cores da abertura e das cédulas.
const Color splashBackgroundColor = Color(0xFFFAFAFC);
const Color splashTitleColor = Color(0xFF111111);
const Color splashTextColor = Color(0xFF7A7D85);
const Color progressTrackColor = Color(0xFFE5E7EB);
const Color progressFillColor = Color(0xFF635BFF);
const Color noteFaceColor = Color(0xFF9CE5B4);
const Color noteThicknessColor = Color(0xFF4BAE73);
const Color noteFrameColor = Color(0xFF58B97E);
const Color noteCircleColor = Color(0xFF47A86D);
const Color noteBandColor = Color(0xFFF3EAD3);
const Color noteBandBorderColor = Color(0xFFE3D6B5);

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: kPlaybackMs),
    );

    _controller.addStatusListener(_handleAnimationStatus);
    _controller.forward();
  }

  Future<void> _handleAnimationStatus(AnimationStatus status) async {
    if (status != AnimationStatus.completed) {
      return;
    }

    await Future<void>.delayed(const Duration(milliseconds: 150));

    if (!mounted) {
      return;
    }

    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (context, animation, secondaryAnimation) {
          return const HomeScreen();
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  double _prog(double time, int startMs, int endMs, Curve curve) {
    final elapsedMs = time * kTotalMs;
    final rawProgress = ((elapsedMs - startMs) / (endMs - startMs)).clamp(
      0.0,
      1.0,
    );

    return curve.transform(rawProgress);
  }

  @override
  void dispose() {
    _controller.removeStatusListener(_handleAnimationStatus);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const overlayStyle = SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle,
      child: Scaffold(
        backgroundColor: splashBackgroundColor,
        body: SafeArea(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final time = _controller.value;

              final titleProgress = _prog(
                time,
                kTitleStartMs,
                kTitleEndMs,
                Curves.easeOut,
              );

              final sloganProgress = _prog(
                time,
                kSloganStartMs,
                kSloganEndMs,
                Curves.easeOut,
              );

              final progress = _prog(
                time,
                kProgressStartMs,
                kProgressEndMs,
                Curves.easeInOutCubic,
              );

              return Stack(
                fit: StackFit.expand,
                children: [
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        RepaintBoundary(
                          child: SizedBox(
                            width: 260,
                            height: 200,
                            child: CustomPaint(
                              painter: MoneyStackPainter(
                                time: time,
                                progressCalculator: _prog,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Opacity(
                          opacity: titleProgress.clamp(0.0, 1.0),
                          child: Transform.translate(
                            offset: Offset(0, 10 * (1 - titleProgress)),
                            child: const Text(
                              'Apex One',
                              style: TextStyle(
                                color: splashTitleColor,
                                fontSize: 32,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.8,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Opacity(
                          opacity: sloganProgress.clamp(0.0, 1.0),
                          child: const SizedBox(
                            width: 260,
                            child: Text(
                              'Envie, gaste e acompanhe cada cartão —\n'
                              'toda a sua vida financeira em um só lugar.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: splashTextColor,
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 48,
                    child: Center(
                      child: Container(
                        width: 110,
                        height: 4,
                        decoration: BoxDecoration(
                          color: progressTrackColor,
                          borderRadius: BorderRadius.circular(99),
                        ),
                        alignment: Alignment.centerLeft,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(99),
                          child: SizedBox(
                            width: 110 * progress.clamp(0.0, 1.0),
                            height: 4,
                            child: const ColoredBox(color: progressFillColor),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

typedef ProgressCalculator = double Function(
  double time,
  int startMs,
  int endMs,
  Curve curve,
);

class MoneyStackPainter extends CustomPainter {
  const MoneyStackPainter({
    required this.time,
    required this.progressCalculator,
  });

  final double time;
  final ProgressCalculator progressCalculator;

  @override
  void paint(Canvas canvas, Size size) {
    final compress = progressCalculator(
      time,
      kCompressStartMs,
      kCompressEndMs,
      Curves.easeOutBack,
    );

    final bandProgress = progressCalculator(
      time,
      kBandStartMs,
      kBandEndMs,
      Curves.easeOut,
    );

    final fallProgresses = List<double>.generate(4, (index) {
      final startMs = kFirstNoteStartMs + (kNoteDelayMs * index);

      return progressCalculator(
        time,
        startMs,
        startMs + kNoteFallDurationMs,
        Curves.easeOutCubic,
      );
    });

    _drawShadow(canvas, opacity: fallProgresses.first.clamp(0.0, 1.0));

    for (var index = 0; index < 4; index++) {
      _drawNote(
        canvas,
        index: index,
        fallProgress: fallProgresses[index],
        compressProgress: compress,
        bandProgress: bandProgress,
      );
    }
  }

  void _drawShadow(Canvas canvas, {required double opacity}) {
    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.07 * opacity)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 9);

    final shadowRect = Rect.fromCenter(
      center: const Offset(cx, baseY + 16),
      width: 190,
      height: 26,
    );

    canvas.drawOval(shadowRect, shadowPaint);
  }

  void _drawNote(
    Canvas canvas, {
    required int index,
    required double fallProgress,
    required double compressProgress,
    required double bandProgress,
  }) {
    final gap = lerpDouble(gapSpaced, gapFinal, compressProgress)!;

    final y = baseY - (index * gap) - ((1 - fallProgress) * dropDistance);

    final opacity = (fallProgress * 2.5).clamp(0.0, 1.0);
    final visibleBandOpacity = (bandProgress * opacity).clamp(0.0, 1.0);

    final noteRect = Rect.fromCenter(
      center: Offset.zero,
      width: noteW,
      height: noteH,
    );

    final noteRRect = RRect.fromRectAndRadius(
      noteRect,
      const Radius.circular(noteRadius),
    );

    _drawThickness(canvas, y: y, opacity: opacity, noteRRect: noteRRect);

    canvas.save();
    canvas.translate(cx, y);
    canvas.scale(1, flatten);
    canvas.rotate(tilt);

    canvas.drawRRect(
      noteRRect,
      Paint()
        ..color = noteFaceColor.withValues(alpha: opacity)
        ..style = PaintingStyle.fill,
    );

    final innerRRect = RRect.fromRectAndRadius(
      noteRect.deflate(7),
      const Radius.circular(5),
    );

    canvas.drawRRect(
      innerRRect,
      Paint()
        ..color = noteFrameColor.withValues(alpha: opacity)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    _drawCornerDots(canvas, opacity: opacity);

    canvas.drawCircle(
      Offset.zero,
      22,
      Paint()
        ..color = noteCircleColor.withValues(alpha: opacity)
        ..style = PaintingStyle.fill,
    );

    _drawDollarSymbol(canvas, opacity: opacity);

    _drawBand(canvas, noteRRect: noteRRect, opacity: visibleBandOpacity);

    canvas.restore();
  }

  void _drawThickness(
    Canvas canvas, {
    required double y,
    required double opacity,
    required RRect noteRRect,
  }) {
    canvas.save();
    canvas.translate(0, thickness);
    canvas.translate(cx, y);
    canvas.scale(1, flatten);
    canvas.rotate(tilt);

    canvas.drawRRect(
      noteRRect,
      Paint()
        ..color = noteThicknessColor.withValues(alpha: opacity)
        ..style = PaintingStyle.fill,
    );

    canvas.restore();
  }

  void _drawCornerDots(Canvas canvas, {required double opacity}) {
    final dotPaint = Paint()
      ..color = noteFrameColor.withValues(alpha: opacity)
      ..style = PaintingStyle.fill;

    const horizontalPosition = (noteW / 2) - 16;
    const verticalPosition = (noteH / 2) - 16;

    const positions = [
      Offset(-horizontalPosition, -verticalPosition),
      Offset(horizontalPosition, -verticalPosition),
      Offset(-horizontalPosition, verticalPosition),
      Offset(horizontalPosition, verticalPosition),
    ];

    for (final position in positions) {
      canvas.drawCircle(position, 3, dotPaint);
    }
  }

  void _drawDollarSymbol(Canvas canvas, {required double opacity}) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: r'$',
        style: TextStyle(
          color: Colors.white.withValues(alpha: opacity),
          fontSize: 26,
          fontWeight: FontWeight.w800,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    textPainter.paint(
      canvas,
      Offset(-textPainter.width / 2, -textPainter.height / 2),
    );
  }

  void _drawBand(
    Canvas canvas, {
    required RRect noteRRect,
    required double opacity,
  }) {
    if (opacity <= 0) {
      return;
    }

    const bandWidth = 24.0;
    const left = -bandWidth / 2;
    const right = bandWidth / 2;

    final bandRect = Rect.fromCenter(
      center: Offset.zero,
      width: bandWidth,
      height: noteH,
    );

    canvas.save();
    canvas.clipRRect(noteRRect);

    canvas.drawRect(
      bandRect,
      Paint()
        ..color = noteBandColor.withValues(alpha: opacity)
        ..style = PaintingStyle.fill,
    );

    final borderPaint = Paint()
      ..color = noteBandBorderColor.withValues(alpha: opacity)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    canvas.drawLine(
      const Offset(left, -noteH / 2),
      const Offset(left, noteH / 2),
      borderPaint,
    );

    canvas.drawLine(
      const Offset(right, -noteH / 2),
      const Offset(right, noteH / 2),
      borderPaint,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant MoneyStackPainter oldDelegate) {
    return oldDelegate.time != time;
  }
}
