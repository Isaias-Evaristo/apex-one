import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

// Tamanho original usado para desenhar a pilha.
const double _designWidth = 260;
const double _designHeight = 200;

// Dimensões e perspectiva das cédulas.
const double _noteWidth = 168;
const double _noteHeight = 92;
const double _noteRadius = 8;
const double _tilt = -0.52;
const double _flatten = 0.55;
const double _thickness = 3;
const double _finalGap = 7;
const double _centerX = 130;
const double _baseY = 150;

// Cores usadas na pilha de dinheiro.
const Color _noteFaceColor = Color(0xFF9CE5B4);
const Color _noteThicknessColor = Color(0xFF4BAE73);
const Color _noteFrameColor = Color(0xFF58B97E);
const Color _noteCircleColor = Color(0xFF47A86D);
const Color _noteBandColor = Color(0xFFF3EAD3);
const Color _noteBandBorderColor = Color(0xFFE3D6B5);

class MoneyStackSymbol extends StatelessWidget {
  const MoneyStackSymbol({super.key, this.width = 48, this.height = 38});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Pilha de dinheiro do Apex One',
      image: true,
      child: RepaintBoundary(
        child: SizedBox(
          width: width,
          height: height,
          child: const CustomPaint(painter: MoneyStackSymbolPainter()),
        ),
      ),
    );
  }
}

class MoneyStackSymbolPainter extends CustomPainter {
  const MoneyStackSymbolPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = math.min(
      size.width / _designWidth,
      size.height / _designHeight,
    );

    final horizontalOffset = (size.width - (_designWidth * scale)) / 2;
    final verticalOffset = (size.height - (_designHeight * scale)) / 2;

    canvas.save();
    canvas.translate(horizontalOffset, verticalOffset);
    canvas.scale(scale);

    _drawShadow(canvas);

    for (var index = 0; index < 4; index++) {
      _drawNote(canvas, index: index);
    }

    canvas.restore();
  }

  void _drawShadow(Canvas canvas) {
    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.07)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 9);

    final shadowRect = Rect.fromCenter(
      center: const Offset(_centerX, _baseY + 16),
      width: 190,
      height: 26,
    );

    canvas.drawOval(shadowRect, shadowPaint);
  }

  void _drawNote(Canvas canvas, {required int index}) {
    final y = _baseY - (index * _finalGap);

    final noteRect = Rect.fromCenter(
      center: Offset.zero,
      width: _noteWidth,
      height: _noteHeight,
    );

    final noteRRect = RRect.fromRectAndRadius(
      noteRect,
      const Radius.circular(_noteRadius),
    );

    _drawThickness(canvas, y: y, noteRRect: noteRRect);

    canvas.save();
    canvas.translate(_centerX, y);
    canvas.scale(1, _flatten);
    canvas.rotate(_tilt);

    canvas.drawRRect(
      noteRRect,
      Paint()
        ..color = _noteFaceColor
        ..style = PaintingStyle.fill,
    );

    final innerRRect = RRect.fromRectAndRadius(
      noteRect.deflate(7),
      const Radius.circular(5),
    );

    canvas.drawRRect(
      innerRRect,
      Paint()
        ..color = _noteFrameColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    _drawCornerDots(canvas);

    canvas.drawCircle(
      Offset.zero,
      22,
      Paint()
        ..color = _noteCircleColor
        ..style = PaintingStyle.fill,
    );

    _drawDollarSymbol(canvas);

    _drawBand(canvas, noteRRect: noteRRect);

    canvas.restore();
  }

  void _drawThickness(
    Canvas canvas, {
    required double y,
    required RRect noteRRect,
  }) {
    canvas.save();
    canvas.translate(0, _thickness);
    canvas.translate(_centerX, y);
    canvas.scale(1, _flatten);
    canvas.rotate(_tilt);

    canvas.drawRRect(
      noteRRect,
      Paint()
        ..color = _noteThicknessColor
        ..style = PaintingStyle.fill,
    );

    canvas.restore();
  }

  void _drawCornerDots(Canvas canvas) {
    final dotPaint = Paint()
      ..color = _noteFrameColor
      ..style = PaintingStyle.fill;

    const horizontalPosition = (_noteWidth / 2) - 16;
    const verticalPosition = (_noteHeight / 2) - 16;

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

  void _drawDollarSymbol(Canvas canvas) {
    final textPainter = TextPainter(
      text: const TextSpan(
        text: r'$',
        style: TextStyle(
          color: Colors.white,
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

  void _drawBand(Canvas canvas, {required RRect noteRRect}) {
    const bandWidth = 24.0;
    const left = -bandWidth / 2;
    const right = bandWidth / 2;

    final bandRect = Rect.fromCenter(
      center: Offset.zero,
      width: bandWidth,
      height: _noteHeight,
    );

    canvas.save();
    canvas.clipRRect(noteRRect);

    canvas.drawRect(
      bandRect,
      Paint()
        ..color = _noteBandColor
        ..style = PaintingStyle.fill,
    );

    final borderPaint = Paint()
      ..color = _noteBandBorderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    canvas.drawLine(
      const Offset(left, -_noteHeight / 2),
      const Offset(left, _noteHeight / 2),
      borderPaint,
    );

    canvas.drawLine(
      const Offset(right, -_noteHeight / 2),
      const Offset(right, _noteHeight / 2),
      borderPaint,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant MoneyStackSymbolPainter oldDelegate) {
    return false;
  }
}
