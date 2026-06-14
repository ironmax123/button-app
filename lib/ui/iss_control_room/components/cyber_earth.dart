import 'dart:math' as math;

import 'package:button_app/model/iss/model.dart';
import 'package:flutter/material.dart';

class CyberEarth extends StatefulWidget {
  final IssPosition position;

  const CyberEarth({super.key, required this.position});

  @override
  State<CyberEarth> createState() => _CyberEarthState();
}

class _CyberEarthState extends State<CyberEarth> {
  double _rotation = 0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragUpdate: (details) {
        setState(() {
          _rotation += details.delta.dx * 0.012;
        });
      },
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: const Color(0xFF061018).withValues(alpha: 0.9),
          border: Border.all(color: const Color(0xFF183D4A), width: 1.5),
        ),
        child: CustomPaint(
          painter: _CyberEarthPainter(widget.position, _rotation),
          child: const SizedBox.expand(),
        ),
      ),
    );
  }
}

class _CyberEarthPainter extends CustomPainter {
  final IssPosition position;
  final double rotation;

  const _CyberEarthPainter(this.position, this.rotation);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) * 0.36;

    final glowPaint = Paint()
      ..color = const Color(0xFF00E5FF).withValues(alpha: 0.12)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 22);
    canvas.drawCircle(center, radius * 1.08, glowPaint);

    final earthPaint = Paint()
      ..shader = const RadialGradient(
        colors: [Color(0xFF123B66), Color(0xFF061522)],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, earthPaint);

    final outlinePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = const Color(0xFF00E5FF);
    canvas.drawCircle(center, radius, outlinePaint);

    final linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = const Color(0xFF7CF7D4).withValues(alpha: 0.48);

    for (var i = -2; i <= 2; i++) {
      final y = center.dy + i * radius / 3;
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(center.dx, y),
          width: radius * 2,
          height: radius / 3,
        ),
        linePaint,
      );
    }

    for (var i = -2; i <= 2; i++) {
      final x = center.dx + math.sin(rotation + i * 0.8) * radius * 0.58;
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(x, center.dy),
          width: radius / 2.5,
          height: radius * 2,
        ),
        linePaint,
      );
    }

    final marker = _markerOffset(center, radius);
    final markerGlow = Paint()
      ..color = const Color(0xFFFFE66D).withValues(alpha: 0.45)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12);
    canvas.drawCircle(marker, 10, markerGlow);

    final markerPaint = Paint()..color = const Color(0xFFFFE66D);
    canvas.drawCircle(marker, 5, markerPaint);

    final labelPainter = TextPainter(
      text: const TextSpan(
        text: 'ISS',
        style: TextStyle(
          color: Color(0xFFFFE66D),
          fontSize: 14,
          fontWeight: FontWeight.w900,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    labelPainter.paint(canvas, marker + const Offset(12, -20));

    final titlePainter = TextPainter(
      text: const TextSpan(
        text: 'ORBITAL POSITION MAP',
        style: TextStyle(
          color: Color(0xFFE8FBFF),
          fontSize: 18,
          fontWeight: FontWeight.w900,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: size.width - 32);
    titlePainter.paint(canvas, const Offset(16, 16));
  }

  Offset _markerOffset(Offset center, double radius) {
    final adjustedLongitude = position.longitude + rotation * 180 / math.pi;
    final normalizedLongitude = ((adjustedLongitude + 180) % 360) - 180;
    final x = center.dx + (normalizedLongitude / 180) * radius;
    final y = center.dy - (position.latitude / 90) * radius;
    final raw = Offset(x, y);
    final vector = raw - center;

    if (vector.distance <= radius) {
      return raw;
    }

    return center + Offset.fromDirection(vector.direction, radius * 0.92);
  }

  @override
  bool shouldRepaint(covariant _CyberEarthPainter oldDelegate) {
    return oldDelegate.position.latitude != position.latitude ||
        oldDelegate.position.longitude != position.longitude ||
        oldDelegate.rotation != rotation;
  }
}
