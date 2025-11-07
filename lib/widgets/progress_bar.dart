import 'dart:math' as math;
import 'package:flutter/material.dart';

class WavyProgressBar extends StatefulWidget {
  final double progress; // 0.0 - 1.0
  final double height;
  final Color activeColor;
  final Color inactiveColor;
  final double strokeWidth;
  final bool animate;

  const WavyProgressBar({
    super.key,
    required this.progress,
    this.height = 6,
    this.activeColor = const Color(0xFF8B7BFF),
    this.inactiveColor = const Color(0xFF2E2E2E),
    this.strokeWidth = 3,
    this.animate = true,
  });

  @override
  State<WavyProgressBar> createState() => _WavyProgressBarState();
}

class _WavyProgressBarState extends State<WavyProgressBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return CustomPaint(
            painter: _WavyPainter(
              progress: widget.progress,
              waveOffset: widget.animate ? _controller.value * 2 * math.pi : 0,
              activeColor: widget.activeColor,
              inactiveColor: widget.inactiveColor,
              strokeWidth: widget.strokeWidth,
            ),
          );
        },
      ),
    );
  }
}

class _WavyPainter extends CustomPainter {
  final double progress;
  final double waveOffset;
  final Color activeColor;
  final Color inactiveColor;
  final double strokeWidth;

  _WavyPainter({
    required this.progress,
    required this.waveOffset,
    required this.activeColor,
    required this.inactiveColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final pathActive = Path();
    final pathInactive = Path();

    final double amplitude = size.height / 2.3;
    final double wavelength = 24.0;
    final double centerY = size.height / 2;

    for (double x = 0; x <= size.width; x++) {
      final y =
          centerY +
          math.sin((x / wavelength * 2 * math.pi) + waveOffset) * amplitude;
      if (x / size.width <= progress) {
        if (x == 0) {
          pathActive.moveTo(x, y);
        } else {
          pathActive.lineTo(x, y);
        }
      } else {
        if (x == 0 || x / size.width <= progress + (1 / size.width)) {
          pathInactive.moveTo(x, y);
        } else {
          pathInactive.lineTo(x, y);
        }
      }
    }

    final activePaint = Paint()
      ..color = activeColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final inactivePaint = Paint()
      ..color = inactiveColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(pathInactive, inactivePaint);
    canvas.drawPath(pathActive, activePaint);
  }

  @override
  bool shouldRepaint(covariant _WavyPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.waveOffset != waveOffset ||
      oldDelegate.activeColor != activeColor ||
      oldDelegate.inactiveColor != inactiveColor;
}
