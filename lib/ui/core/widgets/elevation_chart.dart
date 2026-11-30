import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../domain/models/trail.dart';
import '../theme/app_theme.dart';

/// Interactive elevation profile chart for a hiking trail.
/// Users can tap or drag across the profile or tap waypoint chips to inspect
/// elevation, distance, acclimatization stops, and health posts.
class ElevationChart extends StatelessWidget {
  const ElevationChart({
    super.key,
    required this.waypoints,
    required this.selectedIndex,
    required this.onSelectWaypoint,
    this.height = 175,
  });

  final List<TrailWaypoint> waypoints;
  final int selectedIndex;
  final ValueChanged<int> onSelectWaypoint;
  final double height;

  @override
  Widget build(BuildContext context) {
    if (waypoints.isEmpty) {
      return const SizedBox.shrink();
    }
    final safeIndex = selectedIndex.clamp(0, waypoints.length - 1);
    final active = waypoints[safeIndex];
    final maxElev = waypoints.map((w) => w.elevationMeters).reduce(math.max);
    final minElev = waypoints.map((w) => w.elevationMeters).reduce(math.min);
    final feet = (active.elevationMeters * 3.28084).round();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppTheme.alpineSlate.withValues(alpha: 0.04),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppTheme.alpineSlate.withValues(alpha: 0.08),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Day ${active.day} · ${active.name}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            color: AppTheme.alpineSlate,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${active.elevationMeters} m ($feet ft) · ${active.distanceKmFromStart.toStringAsFixed(0)} km',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: AppTheme.glacierBlue,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (active.isAcclimatizationStop)
                    _MiniBadge(
                      label: 'Acclimatize',
                      color: AppTheme.saffron,
                    ),
                  if (active.hasHealthPost)
                    Padding(
                      padding: const EdgeInsets.only(left: 6),
                      child: _MiniBadge(
                        label: 'Health Post',
                        color: AppTheme.pineGreen,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              LayoutBuilder(
                builder: (context, constraints) {
                  return GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTapDown: (details) => _pickFromDx(
                      details.localPosition.dx,
                      constraints.maxWidth,
                    ),
                    onHorizontalDragUpdate: (details) => _pickFromDx(
                      details.localPosition.dx,
                      constraints.maxWidth,
                    ),
                    child: SizedBox(
                      height: height,
                      width: double.infinity,
                      child: CustomPaint(
                        painter: _ElevationPainter(
                          waypoints: waypoints,
                          selectedIndex: safeIndex,
                          minElev: minElev,
                          maxElev: maxElev,
                        ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 8),
              Text(
                active.summary,
                style: TextStyle(
                  fontSize: 12.5,
                  color: Colors.black.withValues(alpha: 0.72),
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 36,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: waypoints.length,
            separatorBuilder: (_, _) => const SizedBox(width: 6),
            itemBuilder: (context, index) {
              final wp = waypoints[index];
              final selected = index == safeIndex;
              return ChoiceChip(
                label: Text('D${wp.day}: ${wp.elevationMeters}m'),
                selected: selected,
                onSelected: (_) => onSelectWaypoint(index),
                labelStyle: TextStyle(
                  fontSize: 11.5,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: selected ? Colors.white : AppTheme.alpineSlate,
                ),
                selectedColor: AppTheme.alpineSlate,
                backgroundColor: Colors.white,
                visualDensity: VisualDensity.compact,
              );
            },
          ),
        ),
      ],
    );
  }

  void _pickFromDx(double dx, double width) {
    if (waypoints.length <= 1 || width <= 0) {
      onSelectWaypoint(0);
      return;
    }
    const pad = 16.0;
    final usable = math.max(1.0, width - pad * 2);
    final ratio = ((dx - pad) / usable).clamp(0.0, 1.0);
    final idx = (ratio * (waypoints.length - 1)).round();
    onSelectWaypoint(idx);
  }
}

class _MiniBadge extends StatelessWidget {
  const _MiniBadge({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}

class _ElevationPainter extends CustomPainter {
  _ElevationPainter({
    required this.waypoints,
    required this.selectedIndex,
    required this.minElev,
    required this.maxElev,
  });

  final List<TrailWaypoint> waypoints;
  final int selectedIndex;
  final int minElev;
  final int maxElev;

  @override
  void paint(Canvas canvas, Size size) {
    const padLeft = 16.0;
    const padRight = 16.0;
    const padTop = 20.0;
    const padBottom = 22.0;

    final chartW = size.width - padLeft - padRight;
    final chartH = size.height - padTop - padBottom;
    if (chartW <= 0 || chartH <= 0) return;

    final lowerBound = math.max(0, minElev - 300);
    final upperBound = math.max(lowerBound + 500, maxElev + 300);
    final range = (upperBound - lowerBound).toDouble();

    double yFor(int elev) {
      final norm = (elev - lowerBound) / range;
      return padTop + chartH * (1.0 - norm);
    }

    double xFor(int index) {
      if (waypoints.length == 1) return padLeft + chartW / 2;
      return padLeft + (chartW * index / (waypoints.length - 1));
    }

    // Draw AMS 3,500m reference threshold if inside range
    if (3500 >= lowerBound && 3500 <= upperBound) {
      final amsY = yFor(3500);
      final dashPaint = Paint()
        ..color = AppTheme.saffron.withValues(alpha: 0.55)
        ..strokeWidth = 1.2;
      const dashWidth = 5.0;
      const dashSpace = 4.0;
      var startX = padLeft;
      while (startX < size.width - padRight) {
        canvas.drawLine(
          Offset(startX, amsY),
          Offset(math.min(startX + dashWidth, size.width - padRight), amsY),
          dashPaint,
        );
        startX += dashWidth + dashSpace;
      }
      final amsText = TextPainter(
        text: const TextSpan(
          text: '3,500m AMS watch',
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: AppTheme.saffron,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      amsText.paint(canvas, Offset(padLeft, amsY - 13));
    }

    // Build ridge path
    final linePath = Path();
    final areaPath = Path();
    final points = <Offset>[];
    for (var i = 0; i < waypoints.length; i++) {
      final pt = Offset(xFor(i), yFor(waypoints[i].elevationMeters));
      points.add(pt);
      if (i == 0) {
        linePath.moveTo(pt.dx, pt.dy);
        areaPath.moveTo(pt.dx, padTop + chartH);
        areaPath.lineTo(pt.dx, pt.dy);
      } else {
        linePath.lineTo(pt.dx, pt.dy);
        areaPath.lineTo(pt.dx, pt.dy);
      }
    }
    areaPath.lineTo(points.last.dx, padTop + chartH);
    areaPath.close();

    final areaPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppTheme.glacierBlue.withValues(alpha: 0.35),
          AppTheme.glacierBlue.withValues(alpha: 0.03),
        ],
      ).createShader(Rect.fromLTWH(padLeft, padTop, chartW, chartH));
    canvas.drawPath(areaPath, areaPaint);

    final linePaint = Paint()
      ..color = AppTheme.alpineSlate
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(linePath, linePaint);

    // Draw waypoint dots
    for (var i = 0; i < points.length; i++) {
      final pt = points[i];
      final wp = waypoints[i];
      final isSelected = i == selectedIndex;

      if (isSelected) {
        final guidePaint = Paint()
          ..color = AppTheme.crimson.withValues(alpha: 0.35)
          ..strokeWidth = 1.5;
        canvas.drawLine(
          Offset(pt.dx, padTop),
          Offset(pt.dx, padTop + chartH),
          guidePaint,
        );
      }

      final dotColor = isSelected
          ? AppTheme.crimson
          : (wp.isAcclimatizationStop ? AppTheme.saffron : AppTheme.alpineSlate);
      canvas.drawCircle(
        pt,
        isSelected ? 6.5 : 4.0,
        Paint()..color = Colors.white,
      );
      canvas.drawCircle(
        pt,
        isSelected ? 5.0 : 2.8,
        Paint()..color = dotColor,
      );
    }

    // Bottom labels: Start and Peak
    final startLabel = TextPainter(
      text: TextSpan(
        text: '${waypoints.first.elevationMeters}m',
        style: TextStyle(
          fontSize: 10,
          color: Colors.black.withValues(alpha: 0.55),
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    startLabel.paint(canvas, Offset(padLeft, size.height - 15));

    final peakLabel = TextPainter(
      text: TextSpan(
        text: 'Peak: ${maxElev}m',
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: AppTheme.alpineSlate,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    peakLabel.paint(
      canvas,
      Offset(size.width - padRight - peakLabel.width, size.height - 15),
    );
  }

  @override
  bool shouldRepaint(covariant _ElevationPainter oldDelegate) {
    return oldDelegate.selectedIndex != selectedIndex ||
        oldDelegate.waypoints != waypoints;
  }
}
