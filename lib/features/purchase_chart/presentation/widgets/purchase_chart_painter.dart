import 'package:flutter/material.dart';

import 'chart_data.dart';

/// Draws the whole card in reference-image coordinates, then scales it.
class PurchaseChartPainter extends CustomPainter {
  const PurchaseChartPainter();

  static const designSize = Size(516, 450);
  static const _halfWidth = 23.0;
  static const _depth = 10.0;
  static const _ink = Color(0xFF1C1C1E);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / designSize.width);
    _drawBackground(canvas);
    _drawGridLines(canvas);
    _drawFloorShadow(canvas);
    for (final column in yearColumns) {
      _drawColumn(canvas, column);
    }
    _drawAxisLabels(canvas);
    _drawYearLabels(canvas);
    _drawText(
      canvas,
      'Purchase breakup by year',
      const Offset(67, 63),
      fontSize: 22,
    );
    canvas.restore();
  }

  /// Slightly skewed rounded card with a raised rim, as in the reference.
  void _drawBackground(Canvas canvas) {
    final rim = Path()
      ..moveTo(78, 14)
      ..lineTo(418, 27)
      ..quadraticBezierTo(462, 29, 466, 72)
      ..lineTo(486, 392)
      ..quadraticBezierTo(488, 438, 440, 438)
      ..lineTo(82, 431)
      ..quadraticBezierTo(42, 430, 40, 388)
      ..lineTo(28, 58)
      ..quadraticBezierTo(28, 12, 78, 14)
      ..close();
    canvas.drawShadow(rim, const Color(0x99000000), 10, false);
    canvas.drawPath(rim, Paint()..color = const Color(0xFFE6E6E6));

    final face = RRect.fromLTRBR(38, 24, 468, 426, const Radius.circular(46));
    final facePath = Path()..addRRect(face);
    canvas.save();
    canvas.clipPath(rim);
    canvas.drawShadow(facePath, const Color(0x55000000), 3, false);
    canvas.drawPath(facePath, Paint()..color = Colors.white);
    canvas.restore();
  }

  void _drawGridLines(Canvas canvas) {
    final paint = Paint()
      ..color = const Color(0xFFE8E8E8)
      ..strokeWidth = 1;
    for (final y in axisLabels.values) {
      for (var x = 108.0; x < 450; x += 9) {
        canvas.drawLine(Offset(x, y), Offset(x + 5, y), paint);
      }
    }
  }

  void _drawFloorShadow(Canvas canvas) {
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(275, 337), width: 360, height: 52),
      Paint()..color = const Color(0xFFE1E1E1),
    );
  }

  void _drawColumn(Canvas canvas, YearColumn column) {
    for (var i = 0; i < column.segments.length; i++) {
      _drawSegment(canvas, column.x, column.segments[i], segmentStyles[i]);
    }
  }

  void _drawSegment(Canvas canvas, double x, Segment s, SegmentStyle style) {
    _drawFrontFace(canvas, x, s, style.left);
    _drawSideFace(canvas, x, s, style.right);
    _drawTopFace(canvas, x, s.top, style.top);
  }

  /// Left-hand visible face, in shade.
  void _drawFrontFace(Canvas canvas, double x, Segment s, Color color) {
    _drawFace(canvas, [
      Offset(x - _halfWidth, s.top),
      Offset(x, s.top + _depth),
      Offset(x, s.bottom + _depth),
      Offset(x - _halfWidth, s.bottom),
    ], color);
  }

  /// Right-hand visible face, catching more light.
  void _drawSideFace(Canvas canvas, double x, Segment s, Color color) {
    _drawFace(canvas, [
      Offset(x, s.top + _depth),
      Offset(x + _halfWidth, s.top),
      Offset(x + _halfWidth, s.bottom),
      Offset(x, s.bottom + _depth),
    ], color);
  }

  void _drawTopFace(Canvas canvas, double x, double y, Color color) {
    _drawFace(canvas, [
      Offset(x, y - _depth),
      Offset(x + _halfWidth, y),
      Offset(x, y + _depth),
      Offset(x - _halfWidth, y),
    ], color);
  }

  void _drawFace(Canvas canvas, List<Offset> points, Color color) {
    final path = Path()..addPolygon(points, true);
    final bounds = path.getBounds();
    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [color, Color.lerp(color, Colors.black, 0.03)!],
      ).createShader(bounds);
    canvas.drawPath(path, paint);
  }

  void _drawAxisLabels(Canvas canvas) {
    axisLabels.forEach((label, y) {
      _drawText(canvas, label, Offset(66, y), fontSize: 15);
    });
  }

  void _drawYearLabels(Canvas canvas) {
    for (final column in yearColumns) {
      _drawText(
        canvas,
        column.year,
        Offset(column.x - 6, 382),
        fontSize: 15,
        centered: true,
      );
    }
  }

  /// [anchor] is the left-middle of the text, or its centre if [centered].
  void _drawText(
    Canvas canvas,
    String text,
    Offset anchor, {
    required double fontSize,
    bool centered = false,
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: _ink,
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    final dx = centered ? painter.width / 2 : 0.0;
    painter.paint(canvas, anchor - Offset(dx, painter.height / 2));
    painter.dispose();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
