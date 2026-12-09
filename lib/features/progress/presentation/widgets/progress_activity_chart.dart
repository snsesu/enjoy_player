/// Daily practice chart for the Progress board.
///
/// Bars are painted with a [CustomPainter] rather than a chart package so the
/// board keeps the Duet visual language: the brand gradient from the logo /
/// progress ring, token colours for the track, and token radii for the caps.
library;

import 'package:flutter/foundation.dart' show listEquals;
import 'package:material_ui/material_ui.dart';

import 'package:enjoy_player/core/theme/enjoy_tokens.dart';
import 'package:enjoy_player/features/progress/domain/learning_progress.dart';

/// Height of the bar area, excluding the caption row below it.
const double _kChartHeight = 128;

/// Corner radius of one bar cap.
const double _kBarRadius = 3;

/// One bar per day in [days] (oldest → newest), scaled against [maxCount].
class ProgressActivityChart extends StatelessWidget {
  const ProgressActivityChart({
    super.key,
    required this.days,
    required this.maxCount,
    required this.semanticsLabel,
  });

  final List<PracticeDay> days;

  /// Highest activity count in [days]; 0 renders an empty track.
  final int maxCount;

  final String semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final t = EnjoyThemeTokens.of(context);
    return Semantics(
      label: semanticsLabel,
      child: SizedBox(
        height: _kChartHeight,
        width: double.infinity,
        child: CustomPaint(
          painter: _ActivityBarsPainter(
            counts: [for (final day in days) day.activityCount],
            maxCount: maxCount,
            trackColor: t.line,
            gradient: t.logo,
          ),
        ),
      ),
    );
  }
}

class _ActivityBarsPainter extends CustomPainter {
  _ActivityBarsPainter({
    required this.counts,
    required this.maxCount,
    required this.trackColor,
    required this.gradient,
  });

  final List<int> counts;
  final int maxCount;
  final Color trackColor;
  final LinearGradient gradient;

  @override
  void paint(Canvas canvas, Size size) {
    if (counts.isEmpty || size.width <= 0 || size.height <= 0) return;

    const gap = 3.0;
    final slotWidth = size.width / counts.length;
    final barWidth = (slotWidth - gap).clamp(1.0, 14.0).toDouble();
    final baseline = size.height;
    // A zero day still gets a visible stub so the chart reads as a calendar
    // instead of gaps; the stub is the track colour, never the brand gradient.
    final stubHeight = (size.height * 0.02).clamp(1.0, 3.0).toDouble();
    final usableHeight = size.height - stubHeight;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.fill;

    final shaderRect = Rect.fromLTWH(0, 0, size.width, size.height);
    final fillPaint = Paint()
      ..style = PaintingStyle.fill
      ..shader = gradient.createShader(shaderRect);

    for (var i = 0; i < counts.length; i++) {
      final count = counts[i];
      final ratio = maxCount <= 0
          ? 0.0
          : (count / maxCount).clamp(0.0, 1.0).toDouble();
      // A practiced day always shows at least the minimum readable height.
      final barHeight = count <= 0
          ? stubHeight
          : (usableHeight * ratio)
                .clamp(usableHeight * 0.08, usableHeight)
                .toDouble();
      final left = slotWidth * i + (slotWidth - barWidth) / 2;
      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(left, baseline - barHeight, barWidth, barHeight),
        const Radius.circular(_kBarRadius),
      );
      canvas.drawRRect(rect, count <= 0 ? trackPaint : fillPaint);
    }
  }

  @override
  bool shouldRepaint(_ActivityBarsPainter oldDelegate) {
    return !listEquals(oldDelegate.counts, counts) ||
        oldDelegate.maxCount != maxCount ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.gradient != gradient;
  }
}
