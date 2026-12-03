import 'package:apex_one/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

enum ApexOneLogoMode { symbol, full }

class ApexOneLogo extends StatelessWidget {
  const ApexOneLogo({
    super.key,
    this.mode = ApexOneLogoMode.full,
    this.symbolSize = 54,
    this.symbolColor = AppColors.ink,
    this.accentColor = AppColors.accent,
    this.wordmarkColor = AppColors.graphite,
  });

  final ApexOneLogoMode mode;
  final double symbolSize;
  final Color symbolColor;
  final Color accentColor;
  final Color wordmarkColor;

  @override
  Widget build(BuildContext context) {
    final symbol = CustomPaint(
      size: Size(symbolSize, symbolSize * 0.76),
      painter: _MagpieSymbolPainter(
        symbolColor: symbolColor,
        accentColor: accentColor,
      ),
    );

    if (mode == ApexOneLogoMode.symbol) {
      return Semantics(label: 'Símbolo do Apex One', child: symbol);
    }

    return Semantics(
      label: 'Logo do Apex One',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          symbol,
          const SizedBox(width: 12),
          RichText(
            text: TextSpan(
              style: TextStyle(
                color: wordmarkColor,
                fontSize: symbolSize * 0.42,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.8,
              ),
              children: const [
                TextSpan(text: 'Apex One'),
                TextSpan(
                  text: '.',
                  style: TextStyle(color: AppColors.accent),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MagpieSymbolPainter extends CustomPainter {
  const _MagpieSymbolPainter({
    required this.symbolColor,
    required this.accentColor,
  });

  final Color symbolColor;
  final Color accentColor;

  @override
  void paint(Canvas canvas, Size size) {
    final width = size.width;
    final height = size.height;

    final bodyPaint = Paint()
      ..color = symbolColor
      ..style = PaintingStyle.fill;

    final accentPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill;

    final tail = Path()
      ..moveTo(width * 0.32, height * 0.61)
      ..lineTo(width * 0.02, height * 0.94)
      ..lineTo(width * 0.42, height * 0.73)
      ..close();

    canvas.drawPath(tail, bodyPaint);

    final body = Path()
      ..moveTo(width * 0.18, height * 0.62)
      ..cubicTo(
        width * 0.30,
        height * 0.27,
        width * 0.61,
        height * 0.17,
        width * 0.78,
        height * 0.38,
      )
      ..cubicTo(
        width * 0.90,
        height * 0.54,
        width * 0.78,
        height * 0.76,
        width * 0.56,
        height * 0.80,
      )
      ..cubicTo(
        width * 0.39,
        height * 0.83,
        width * 0.25,
        height * 0.75,
        width * 0.18,
        height * 0.62,
      )
      ..close();

    canvas.drawPath(body, bodyPaint);

    final beak = Path()
      ..moveTo(width * 0.78, height * 0.36)
      ..lineTo(width, height * 0.44)
      ..lineTo(width * 0.79, height * 0.51)
      ..close();

    canvas.drawPath(beak, bodyPaint);

    final wing = Path()
      ..moveTo(width * 0.28, height * 0.56)
      ..cubicTo(
        width * 0.42,
        height * 0.35,
        width * 0.63,
        height * 0.34,
        width * 0.73,
        height * 0.48,
      )
      ..cubicTo(
        width * 0.61,
        height * 0.68,
        width * 0.43,
        height * 0.73,
        width * 0.28,
        height * 0.56,
      )
      ..close();

    canvas.drawPath(wing, accentPaint);

    canvas.drawCircle(
      Offset(width * 0.77, height * 0.36),
      height * 0.045,
      Paint()..color = AppColors.gold,
    );
  }

  @override
  bool shouldRepaint(covariant _MagpieSymbolPainter oldDelegate) {
    return oldDelegate.symbolColor != symbolColor ||
        oldDelegate.accentColor != accentColor;
  }
}
