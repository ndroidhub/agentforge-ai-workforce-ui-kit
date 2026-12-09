import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Concentric radial orbital fan with live node markers for Splash & Topology.
class RadialWorkforcePainter extends CustomPainter {
  const RadialWorkforcePainter({
    required this.primary,
    required this.accent,
    required this.success,
    required this.border,
    required this.surface,
    this.rotation = 0.0,
  });

  final Color primary;
  final Color accent;
  final Color success;
  final Color border;
  final Color surface;
  final double rotation;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxR = math.min(size.width, size.height) * 0.46;

    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = border;

    // 3 concentric orbital rings
    for (final factor in [0.42, 0.70, 0.96]) {
      canvas.drawCircle(center, maxR * factor, ringPaint);
    }

    // Active swept arc on outer ring
    final arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round
      ..color = primary;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: maxR * 0.96),
      -math.pi / 2 + rotation,
      math.pi * 0.68,
      false,
      arcPaint,
    );

    // 8 radial spoke lines + orbital nodes
    final spokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..color = primary.withValues(alpha: 0.28);

    const nodeCount = 8;
    for (int i = 0; i < nodeCount; i++) {
      final angle = (2 * math.pi * i / nodeCount) + rotation * 0.35;
      final rFactor = i.isEven ? 0.96 : 0.70;
      final nodePos = Offset(
        center.dx + math.cos(angle) * maxR * rFactor,
        center.dy + math.sin(angle) * maxR * rFactor,
      );
      canvas.drawLine(center, nodePos, spokePaint);

      final dotColor = i == 0
          ? accent
          : (i % 3 == 0 ? success : primary);

      canvas.drawCircle(
        nodePos,
        7.5,
        Paint()..color = surface,
      );
      canvas.drawCircle(
        nodePos,
        7.5,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.8
          ..color = dotColor,
      );
      canvas.drawCircle(
        nodePos,
        3.2,
        Paint()..color = dotColor,
      );
    }

    // Center core
    canvas.drawCircle(
      center,
      maxR * 0.22,
      Paint()..color = primary.withValues(alpha: 0.14),
    );
    canvas.drawCircle(
      center,
      maxR * 0.15,
      Paint()..color = primary,
    );
  }

  @override
  bool shouldRepaint(covariant RadialWorkforcePainter oldDelegate) {
    return oldDelegate.rotation != rotation ||
        oldDelegate.primary != primary ||
        oldDelegate.border != border;
  }
}

/// Segmented radial arc gauge for quotas, compliance scores, and SLA meters.
class TelemetryGaugePainter extends CustomPainter {
  const TelemetryGaugePainter({
    required this.progress,
    required this.activeColor,
    required this.trackColor,
    this.strokeWidth = 10.0,
    this.ticks = 32,
  });

  final double progress;
  final Color activeColor;
  final Color trackColor;
  final double strokeWidth;
  final int ticks;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    const startAngle = math.pi * 0.78;
    const sweepTotal = math.pi * 1.44;

    final trackPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..color = trackColor;

    final activePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..color = activeColor;

    canvas.drawArc(rect, startAngle, sweepTotal, false, trackPaint);
    canvas.drawArc(
      rect,
      startAngle,
      sweepTotal * progress.clamp(0.0, 1.0),
      false,
      activePaint,
    );

    // Inner Swiss tick marks
    final tickPaint = Paint()
      ..strokeWidth = 1.2
      ..color = trackColor;
    for (int i = 0; i <= ticks; i++) {
      final a = startAngle + (sweepTotal * i / ticks);
      final p1 = Offset(
        center.dx + math.cos(a) * (radius - strokeWidth * 0.9),
        center.dy + math.sin(a) * (radius - strokeWidth * 0.9),
      );
      final p2 = Offset(
        center.dx + math.cos(a) * (radius - strokeWidth * 1.35),
        center.dy + math.sin(a) * (radius - strokeWidth * 1.35),
      );
      canvas.drawLine(p1, p2, tickPaint);
    }
  }

  @override
  bool shouldRepaint(covariant TelemetryGaugePainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.activeColor != activeColor ||
        oldDelegate.trackColor != trackColor;
  }
}

/// Smooth sparkline with gradient area fill.
class SparklinePainter extends CustomPainter {
  const SparklinePainter({
    required this.values,
    required this.color,
    this.strokeWidth = 2.0,
  });

  final List<double> values;
  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.length < 2) return;
    final minV = values.reduce(math.min);
    final maxV = values.reduce(math.max);
    final span = (maxV - minV).abs() < 0.0001 ? 1.0 : (maxV - minV);

    final path = Path();
    final fillPath = Path();

    for (int i = 0; i < values.length; i++) {
      final x = (i / (values.length - 1)) * size.width;
      final norm = (values[i] - minV) / span;
      final y = size.height - (norm * size.height * 0.82 + size.height * 0.09);
      if (i == 0) {
        path.moveTo(x, y);
        fillPath.moveTo(x, size.height);
        fillPath.lineTo(x, y);
      } else {
        path.lineTo(x, y);
        fillPath.lineTo(x, y);
      }
    }

    fillPath.lineTo(size.width, size.height);
    fillPath.close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          color.withValues(alpha: 0.28),
          color.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawPath(fillPath, fillPaint);

    final linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = color;

    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(covariant SparklinePainter oldDelegate) {
    return oldDelegate.values != values || oldDelegate.color != color;
  }
}

/// Live EKG heartbeat waveform for Workforce Heartbeat Wall.
class HeartbeatEkgPainter extends CustomPainter {
  const HeartbeatEkgPainter({
    required this.color,
    this.phase = 0.0,
  });

  final Color color;
  final double phase;

  @override
  void paint(Canvas canvas, Size size) {
    final midY = size.height * 0.54;
    final path = Path();
    const samples = 28;
    for (int i = 0; i <= samples; i++) {
      final t = i / samples;
      final x = t * size.width;
      final shifted = (t + phase) % 1.0;
      double amp = 0;
      if (shifted > 0.35 && shifted < 0.42) {
        amp = -size.height * 0.14;
      } else if (shifted >= 0.42 && shifted < 0.49) {
        amp = -size.height * 0.40;
      } else if (shifted >= 0.49 && shifted < 0.56) {
        amp = size.height * 0.28;
      } else if (shifted >= 0.56 && shifted < 0.64) {
        amp = -size.height * 0.12;
      }
      final y = midY + amp;
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(covariant HeartbeatEkgPainter oldDelegate) {
    return oldDelegate.phase != phase || oldDelegate.color != color;
  }
}

/// Multi-segment Donut Chart for Token Pool Allocation.
class DonutAllocationPainter extends CustomPainter {
  const DonutAllocationPainter({
    required this.segments,
    required this.colors,
    this.strokeWidth = 18.0,
  });

  final List<double> segments;
  final List<Color> colors;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final total = segments.fold<double>(0, (a, b) => a + b);
    if (total <= 0) return;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    double start = -math.pi / 2;
    for (int i = 0; i < segments.length; i++) {
      final sweep = (segments[i] / total) * 2 * math.pi;
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.butt
        ..color = colors[i % colors.length];
      canvas.drawArc(rect, start + 0.03, math.max(0.02, sweep - 0.06), false, paint);
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant DonutAllocationPainter oldDelegate) {
    return oldDelegate.segments != segments || oldDelegate.colors != colors;
  }
}

/// 6-axis Capability Benchmark Radar Chart for Persona Studio.
class RadarCapabilityPainter extends CustomPainter {
  const RadarCapabilityPainter({
    required this.scores,
    required this.primary,
    required this.border,
  });

  final List<double> scores;
  final Color primary;
  final Color border;

  @override
  void paint(Canvas canvas, Size size) {
    if (scores.length < 3) return;
    final center = Offset(size.width / 2, size.height / 2);
    final maxR = math.min(size.width, size.height) * 0.44;
    final n = scores.length;

    final gridPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..color = border;

    for (final ring in [0.33, 0.66, 1.0]) {
      final path = Path();
      for (int i = 0; i < n; i++) {
        final angle = -math.pi / 2 + (2 * math.pi * i / n);
        final pt = Offset(
          center.dx + math.cos(angle) * maxR * ring,
          center.dy + math.sin(angle) * maxR * ring,
        );
        if (i == 0) {
          path.moveTo(pt.dx, pt.dy);
        } else {
          path.lineTo(pt.dx, pt.dy);
        }
      }
      path.close();
      canvas.drawPath(path, gridPaint);
    }

    for (int i = 0; i < n; i++) {
      final angle = -math.pi / 2 + (2 * math.pi * i / n);
      canvas.drawLine(
        center,
        Offset(center.dx + math.cos(angle) * maxR, center.dy + math.sin(angle) * maxR),
        gridPaint,
      );
    }

    final dataPath = Path();
    for (int i = 0; i < n; i++) {
      final angle = -math.pi / 2 + (2 * math.pi * i / n);
      final r = maxR * scores[i].clamp(0.05, 1.0);
      final pt = Offset(center.dx + math.cos(angle) * r, center.dy + math.sin(angle) * r);
      if (i == 0) {
        dataPath.moveTo(pt.dx, pt.dy);
      } else {
        dataPath.lineTo(pt.dx, pt.dy);
      }
    }
    dataPath.close();

    canvas.drawPath(dataPath, Paint()..color = primary.withValues(alpha: 0.24));
    canvas.drawPath(
      dataPath,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..color = primary,
    );
  }

  @override
  bool shouldRepaint(covariant RadarCapabilityPainter oldDelegate) {
    return oldDelegate.scores != scores || oldDelegate.primary != primary;
  }
}

/// Smooth latency vs reasoning tradeoff curve painter.
class TradeoffCurvePainter extends CustomPainter {
  const TradeoffCurvePainter({
    required this.effort,
    required this.primary,
    required this.success,
    required this.border,
  });

  final double effort;
  final Color primary;
  final Color success;
  final Color border;

  @override
  void paint(Canvas canvas, Size size) {
    final axisPaint = Paint()
      ..strokeWidth = 1.0
      ..color = border;
    canvas.drawLine(Offset(0, size.height - 8), Offset(size.width, size.height - 8), axisPaint);
    canvas.drawLine(const Offset(8, 0), Offset(8, size.height), axisPaint);

    final path = Path()
      ..moveTo(8, size.height - 14)
      ..quadraticBezierTo(size.width * 0.45, size.height * 0.25, size.width - 8, 12);

    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..color = primary,
    );

    final x = 8 + (size.width - 16) * effort.clamp(0.0, 1.0);
    final y = (size.height - 14) * (1 - math.pow(effort.clamp(0.0, 1.0), 0.55)) + 10;
    canvas.drawCircle(Offset(x, y), 6, Paint()..color = success);
  }

  @override
  bool shouldRepaint(covariant TradeoffCurvePainter oldDelegate) {
    return oldDelegate.effort != effort || oldDelegate.primary != primary;
  }
}

/// Visual DAG Topology & Multi-Node Canvas Painter for Batch 03.
class DagTopologyPainter extends CustomPainter {
  const DagTopologyPainter({
    required this.primary,
    required this.success,
    required this.warning,
    required this.accent,
    required this.border,
    required this.surface,
  });

  final Color primary;
  final Color success;
  final Color warning;
  final Color accent;
  final Color border;
  final Color surface;

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = border.withValues(alpha: 0.45)
      ..strokeWidth = 1.0;

    for (double x = 16; x < size.width; x += 24) {
      for (double y = 16; y < size.height; y += 24) {
        canvas.drawCircle(Offset(x, y), 1.0, gridPaint);
      }
    }

    final n1 = Offset(size.width * 0.14, size.height * 0.50);
    final n2 = Offset(size.width * 0.44, size.height * 0.25);
    final n3 = Offset(size.width * 0.44, size.height * 0.75);
    final n4 = Offset(size.width * 0.78, size.height * 0.50);

    void drawBezier(Offset a, Offset b, Color col) {
      final path = Path()
        ..moveTo(a.dx, a.dy)
        ..cubicTo(a.dx + 45, a.dy, b.dx - 45, b.dy, b.dx, b.dy);
      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.2
          ..color = col,
      );
    }

    drawBezier(n1, n2, primary);
    drawBezier(n1, n3, warning);
    drawBezier(n2, n4, success);
    drawBezier(n3, n4, accent);

    for (final node in [(n1, primary), (n2, success), (n3, warning), (n4, primary)]) {
      final rect = RRect.fromRectAndRadius(
        Rect.fromCenter(center: node.$1, width: 58, height: 32),
        const Radius.circular(8),
      );
      canvas.drawRRect(rect, Paint()..color = surface);
      canvas.drawRRect(
        rect,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6
          ..color = node.$2,
      );
      canvas.drawCircle(Offset(node.$1.dx - 16, node.$1.dy), 4, Paint()..color = node.$2);
    }
  }

  @override
  bool shouldRepaint(covariant DagTopologyPainter oldDelegate) {
    return oldDelegate.primary != primary || oldDelegate.border != border;
  }
}

/// Conditional Branching & Fan-Out Flow Painter.
class BranchFlowPainter extends CustomPainter {
  const BranchFlowPainter({
    required this.primary,
    required this.success,
    required this.accent,
    required this.surface,
  });

  final Color primary;
  final Color success;
  final Color accent;
  final Color surface;

  @override
  void paint(Canvas canvas, Size size) {
    final root = Offset(size.width * 0.16, size.height * 0.50);
    final branches = [
      (Offset(size.width * 0.80, size.height * 0.20), success),
      (Offset(size.width * 0.80, size.height * 0.50), primary),
      (Offset(size.width * 0.80, size.height * 0.80), accent),
    ];

    for (final b in branches) {
      final p = Path()
        ..moveTo(root.dx, root.dy)
        ..cubicTo(size.width * 0.45, root.dy, size.width * 0.50, b.$1.dy, b.$1.dx, b.$1.dy);
      canvas.drawPath(
        p,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.0
          ..color = b.$2,
      );
      canvas.drawCircle(b.$1, 9, Paint()..color = surface);
      canvas.drawCircle(
        b.$1,
        9,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.0
          ..color = b.$2,
      );
    }

    canvas.drawCircle(root, 12, Paint()..color = primary);
  }

  @override
  bool shouldRepaint(covariant BranchFlowPainter oldDelegate) {
    return oldDelegate.primary != primary || oldDelegate.success != success;
  }
}

/// Parallel Swarm Worker Heatmap Grid Painter for Batch 04.
class SwarmHeatmapPainter extends CustomPainter {
  const SwarmHeatmapPainter({
    required this.primary,
    required this.success,
    required this.warning,
    required this.border,
  });

  final Color primary;
  final Color success;
  final Color warning;
  final Color border;

  @override
  void paint(Canvas canvas, Size size) {
    const cols = 10;
    const rows = 4;
    final cellW = (size.width - (cols - 1) * 4) / cols;
    final cellH = (size.height - (rows - 1) * 4) / rows;

    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        final idx = r * cols + c;
        final load = ((idx * 11 + 3) % 10) / 10.0;
        final baseColor = load > 0.8
            ? warning
            : (load > 0.4 ? primary : success);
        final rect = RRect.fromRectAndRadius(
          Rect.fromLTWH(c * (cellW + 4), r * (cellH + 4), cellW, cellH),
          const Radius.circular(4),
        );
        canvas.drawRRect(rect, Paint()..color = baseColor.withValues(alpha: 0.25 + load * 0.7));
      }
    }
  }

  @override
  bool shouldRepaint(covariant SwarmHeatmapPainter oldDelegate) {
    return oldDelegate.primary != primary || oldDelegate.border != border;
  }
}

/// Flamegraph Latency & Span Waterfall Painter for Batch 04.
class FlamegraphTracePainter extends CustomPainter {
  const FlamegraphTracePainter({
    required this.primary,
    required this.success,
    required this.warning,
    required this.accent,
  });

  final Color primary;
  final Color success;
  final Color warning;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final spans = [
      (0.0, 1.0, 0, primary),
      (0.04, 0.35, 1, success),
      (0.38, 0.86, 1, warning),
      (0.40, 0.62, 2, primary),
      (0.64, 0.84, 2, accent),
      (0.88, 0.98, 1, success),
    ];
    final rowH = (size.height - 12) / 3;
    for (final s in spans) {
      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(
          s.$1 * size.width,
          s.$3 * (rowH + 4),
          math.max(12.0, (s.$2 - s.$1) * size.width),
          rowH - 2,
        ),
        const Radius.circular(5),
      );
      canvas.drawRRect(rect, Paint()..color = s.$4);
    }
  }

  @override
  bool shouldRepaint(covariant FlamegraphTracePainter oldDelegate) {
    return oldDelegate.primary != primary || oldDelegate.accent != accent;
  }
}

/// 5x5 Blast-Radius & Reversibility Risk Matrix Painter for Batch 05.
class RiskMatrixPainter extends CustomPainter {
  const RiskMatrixPainter({
    required this.success,
    required this.warning,
    required this.accent,
    required this.border,
  });

  final Color success;
  final Color warning;
  final Color accent;
  final Color border;

  @override
  void paint(Canvas canvas, Size size) {
    const dim = 5;
    final cellW = (size.width - (dim - 1) * 4) / dim;
    final cellH = (size.height - (dim - 1) * 4) / dim;

    for (int r = 0; r < dim; r++) {
      for (int c = 0; c < dim; c++) {
        final score = (dim - 1 - r) + c;
        final col = score >= 6
            ? accent
            : (score >= 3 ? warning : success);
        final rect = RRect.fromRectAndRadius(
          Rect.fromLTWH(c * (cellW + 4), r * (cellH + 4), cellW, cellH),
          const Radius.circular(4),
        );
        canvas.drawRRect(rect, Paint()..color = col.withValues(alpha: 0.35 + (score / 10.0) * 0.5));
      }
    }
    // Highlighted active action marker
    canvas.drawCircle(Offset(cellW * 3.5 + 12, cellH * 1.5 + 4), 6, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant RiskMatrixPainter oldDelegate) {
    return oldDelegate.accent != accent || oldDelegate.border != border;
  }
}

/// HITL Approval vs Override Funnel Painter for Batch 05.
class ApprovalFunnelPainter extends CustomPainter {
  const ApprovalFunnelPainter({
    required this.primary,
    required this.success,
    required this.warning,
    required this.accent,
  });

  final Color primary;
  final Color success;
  final Color warning;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final stages = [
      (1.0, primary),
      (0.76, success),
      (0.32, warning),
      (0.12, accent),
    ];
    final barH = (size.height - 18) / stages.length;
    for (int i = 0; i < stages.length; i++) {
      final w = size.width * stages[i].$1;
      final x = (size.width - w) / 2;
      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(x, i * (barH + 6), w, barH),
        const Radius.circular(6),
      );
      canvas.drawRRect(rect, Paint()..color = stages[i].$2);
    }
  }

  @override
  bool shouldRepaint(covariant ApprovalFunnelPainter oldDelegate) {
    return oldDelegate.primary != primary || oldDelegate.success != success;
  }
}

/// MCP Server Mesh & Client-Host Topology Painter for Batch 06.
class McpTopologyPainter extends CustomPainter {
  const McpTopologyPainter({
    required this.primary,
    required this.success,
    required this.warning,
    required this.border,
    required this.surface,
  });

  final Color primary;
  final Color success;
  final Color warning;
  final Color border;
  final Color surface;

  @override
  void paint(Canvas canvas, Size size) {
    final host = Offset(size.width * 0.22, size.height * 0.50);
    final servers = [
      (Offset(size.width * 0.78, size.height * 0.18), success),
      (Offset(size.width * 0.78, size.height * 0.50), primary),
      (Offset(size.width * 0.78, size.height * 0.82), warning),
    ];

    for (final s in servers) {
      canvas.drawLine(
        host,
        s.$1,
        Paint()
          ..strokeWidth = 2.0
          ..color = s.$2.withValues(alpha: 0.75),
      );
      final r = RRect.fromRectAndRadius(
        Rect.fromCenter(center: s.$1, width: 64, height: 28),
        const Radius.circular(8),
      );
      canvas.drawRRect(r, Paint()..color = surface);
      canvas.drawRRect(
        r,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.8
          ..color = s.$2,
      );
    }

    final hostRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: host, width: 72, height: 42),
      const Radius.circular(10),
    );
    canvas.drawRRect(hostRect, Paint()..color = primary);
  }

  @override
  bool shouldRepaint(covariant McpTopologyPainter oldDelegate) {
    return oldDelegate.primary != primary || oldDelegate.border != border;
  }
}

/// JSON-RPC 2.0 Latency Histogram Bar Painter for Batch 06.
class RpcLatencyPainter extends CustomPainter {
  const RpcLatencyPainter({
    required this.primary,
    required this.success,
    required this.warning,
  });

  final Color primary;
  final Color success;
  final Color warning;

  @override
  void paint(Canvas canvas, Size size) {
    final bars = [0.22, 0.48, 0.85, 0.62, 0.34, 0.18, 0.12, 0.08];
    final bw = (size.width - (bars.length - 1) * 6) / bars.length;
    for (int i = 0; i < bars.length; i++) {
      final h = size.height * bars[i];
      final col = i < 3 ? success : (i < 6 ? primary : warning);
      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(i * (bw + 6), size.height - h, bw, h),
        const Radius.circular(4),
      );
      canvas.drawRRect(rect, Paint()..color = col);
    }
  }

  @override
  bool shouldRepaint(covariant RpcLatencyPainter oldDelegate) {
    return oldDelegate.primary != primary || oldDelegate.success != success;
  }
}

/// Webhook Event Firehose & Throughput Stream Painter for Batch 07.
class WebhookThroughputPainter extends CustomPainter {
  const WebhookThroughputPainter({
    required this.primary,
    required this.success,
    required this.accent,
  });

  final Color primary;
  final Color success;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final pts = [0.35, 0.52, 0.48, 0.72, 0.85, 0.64, 0.90, 0.78, 0.94, 0.82];
    final stepW = size.width / (pts.length - 1);
    final path = Path();
    for (int i = 0; i < pts.length; i++) {
      final x = i * stepW;
      final y = size.height - pts[i] * size.height * 0.85;
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
      canvas.drawCircle(Offset(x, y), 3.5, Paint()..color = i == 8 ? accent : success);
    }
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..color = primary,
    );
  }

  @override
  bool shouldRepaint(covariant WebhookThroughputPainter oldDelegate) {
    return oldDelegate.primary != primary || oldDelegate.success != success;
  }
}

/// GraphQL & OpenAPI Schema Entity Graph Painter for Batch 07.
class ApiSchemaGraphPainter extends CustomPainter {
  const ApiSchemaGraphPainter({
    required this.primary,
    required this.success,
    required this.border,
    required this.surface,
  });

  final Color primary;
  final Color success;
  final Color border;
  final Color surface;

  @override
  void paint(Canvas canvas, Size size) {
    final root = Offset(size.width * 0.5, size.height * 0.22);
    final children = [
      Offset(size.width * 0.2, size.height * 0.76),
      Offset(size.width * 0.5, size.height * 0.76),
      Offset(size.width * 0.8, size.height * 0.76),
    ];

    for (final ch in children) {
      canvas.drawLine(root, ch, Paint()..strokeWidth = 1.8..color = border);
      final r = RRect.fromRectAndRadius(Rect.fromCenter(center: ch, width: 58, height: 28), const Radius.circular(6));
      canvas.drawRRect(r, Paint()..color = surface);
      canvas.drawRRect(r, Paint()..style = PaintingStyle.stroke..strokeWidth = 1.6..color = success);
    }

    final rr = RRect.fromRectAndRadius(Rect.fromCenter(center: root, width: 76, height: 32), const Radius.circular(8));
    canvas.drawRRect(rr, Paint()..color = primary);
  }

  @override
  bool shouldRepaint(covariant ApiSchemaGraphPainter oldDelegate) {
    return oldDelegate.primary != primary || oldDelegate.border != border;
  }
}

/// 2D UMAP Vector Cluster Scatter Plot Painter for Batch 08.
class VectorClusterPainter extends CustomPainter {
  const VectorClusterPainter({
    required this.primary,
    required this.success,
    required this.warning,
    required this.accent,
  });

  final Color primary;
  final Color success;
  final Color warning;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final clusters = [
      (0.24, 0.30, primary),
      (0.72, 0.28, success),
      (0.32, 0.74, warning),
      (0.76, 0.72, accent),
    ];

    for (final cl in clusters) {
      final cx = cl.$1 * size.width;
      final cy = cl.$2 * size.height;
      canvas.drawCircle(Offset(cx, cy), 26, Paint()..color = cl.$3.withValues(alpha: 0.14));
      for (int i = 0; i < 6; i++) {
        final angle = i * math.pi / 3;
        final dx = math.cos(angle) * (10 + (i % 3) * 5);
        final dy = math.sin(angle) * (10 + (i % 2) * 6);
        canvas.drawCircle(Offset(cx + dx, cy + dy), 3.5, Paint()..color = cl.$3);
      }
    }
  }

  @override
  bool shouldRepaint(covariant VectorClusterPainter oldDelegate) {
    return oldDelegate.primary != primary || oldDelegate.success != success;
  }
}

/// Hybrid Dense + BM25 Retrieval Score Bars Painter for Batch 08.
class RetrievalScorePainter extends CustomPainter {
  const RetrievalScorePainter({
    required this.primary,
    required this.success,
    required this.border,
  });

  final Color primary;
  final Color success;
  final Color border;

  @override
  void paint(Canvas canvas, Size size) {
    final rows = [0.94, 0.88, 0.76, 0.62];
    final rowH = (size.height - 18) / rows.length;
    for (int i = 0; i < rows.length; i++) {
      final y = i * (rowH + 6);
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromLTWH(0, y, size.width, rowH), const Radius.circular(5)),
        Paint()..color = border.withValues(alpha: 0.4),
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromLTWH(0, y, size.width * rows[i], rowH), const Radius.circular(5)),
        Paint()..color = i < 2 ? success : primary,
      );
    }
  }

  @override
  bool shouldRepaint(covariant RetrievalScorePainter oldDelegate) {
    return oldDelegate.primary != primary || oldDelegate.success != success;
  }
}

/// Entity-Relation Episodic Memory Graph Painter for Batch 09.
class MemoryGraphPainter extends CustomPainter {
  const MemoryGraphPainter({
    required this.primary,
    required this.success,
    required this.warning,
    required this.border,
    required this.surface,
  });

  final Color primary;
  final Color success;
  final Color warning;
  final Color border;
  final Color surface;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width * 0.5, size.height * 0.5);
    final nodes = [
      (Offset(size.width * 0.18, size.height * 0.28), primary),
      (Offset(size.width * 0.82, size.height * 0.28), success),
      (Offset(size.width * 0.22, size.height * 0.78), warning),
      (Offset(size.width * 0.78, size.height * 0.78), primary),
    ];

    for (final n in nodes) {
      canvas.drawLine(center, n.$1, Paint()..strokeWidth = 1.6..color = border);
      canvas.drawCircle(n.$1, 12, Paint()..color = surface);
      canvas.drawCircle(n.$1, 12, Paint()..style = PaintingStyle.stroke..strokeWidth = 2..color = n.$2);
    }
    canvas.drawCircle(center, 16, Paint()..color = primary);
  }

  @override
  bool shouldRepaint(covariant MemoryGraphPainter oldDelegate) {
    return oldDelegate.primary != primary || oldDelegate.border != border;
  }
}

/// Context Window Compression & Ebbinghaus Decay Curve Painter for Batch 09.
class ContextCompressionPainter extends CustomPainter {
  const ContextCompressionPainter({
    required this.primary,
    required this.success,
    required this.border,
  });

  final Color primary;
  final Color success;
  final Color border;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()..moveTo(0, 12);
    for (int i = 1; i <= 20; i++) {
      final t = i / 20.0;
      final x = t * size.width;
      final y = 12 + (size.height - 24) * (1 - math.exp(-t * 2.6));
      path.lineTo(x, y);
    }
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..color = primary,
    );
    canvas.drawCircle(Offset(size.width * 0.6, size.height * 0.72), 5, Paint()..color = success);
  }

  @override
  bool shouldRepaint(covariant ContextCompressionPainter oldDelegate) {
    return oldDelegate.primary != primary || oldDelegate.success != success;
  }
}

/// MicroVM & Sandbox CPU/RAM/GPU Resource Utilization Painter for Batch 10.
class SandboxResourcePainter extends CustomPainter {
  const SandboxResourcePainter({
    required this.primary,
    required this.success,
    required this.warning,
    required this.border,
  });

  final Color primary;
  final Color success;
  final Color warning;
  final Color border;

  @override
  void paint(Canvas canvas, Size size) {
    final bars = [0.68, 0.42, 0.84, 0.55, 0.76, 0.34, 0.91, 0.62];
    final barW = (size.width - 28) / bars.length;
    for (int i = 0; i < bars.length; i++) {
      final x = 14 + i * barW + 4;
      final h = (size.height - 24) * bars[i];
      final y = size.height - 12 - h;
      final color = bars[i] > 0.85
          ? warning
          : (bars[i] > 0.6 ? primary : success);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, y, barW - 8, h),
          const Radius.circular(4),
        ),
        Paint()..color = color,
      );
    }
    canvas.drawLine(
      Offset(10, size.height - 12),
      Offset(size.width - 10, size.height - 12),
      Paint()
        ..strokeWidth = 1.2
        ..color = border,
    );
  }

  @override
  bool shouldRepaint(covariant SandboxResourcePainter oldDelegate) {
    return oldDelegate.primary != primary ||
        oldDelegate.success != success ||
        oldDelegate.warning != warning;
  }
}

/// Interactive DOM Accessibility Tree & Node Hierarchy Painter for Batch 10.
class DomTreePainter extends CustomPainter {
  const DomTreePainter({
    required this.primary,
    required this.success,
    required this.border,
    required this.surface,
  });

  final Color primary;
  final Color success;
  final Color border;
  final Color surface;

  @override
  void paint(Canvas canvas, Size size) {
    final root = Offset(24, size.height * 0.22);
    final children = [
      Offset(size.width * 0.36, size.height * 0.46),
      Offset(size.width * 0.36, size.height * 0.74),
      Offset(size.width * 0.72, size.height * 0.46),
      Offset(size.width * 0.72, size.height * 0.74),
    ];

    final linePaint = Paint()
      ..strokeWidth = 1.5
      ..color = border;

    canvas.drawLine(root, children[0], linePaint);
    canvas.drawLine(root, children[1], linePaint);
    canvas.drawLine(children[0], children[2], linePaint);
    canvas.drawLine(children[1], children[3], linePaint);

    for (int i = 0; i < children.length; i++) {
      final pt = children[i];
      final color = i >= 2 ? success : primary;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: pt, width: 42, height: 18),
          const Radius.circular(6),
        ),
        Paint()..color = surface,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: pt, width: 42, height: 18),
          const Radius.circular(6),
        ),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.8
          ..color = color,
      );
    }

    canvas.drawCircle(root, 10, Paint()..color = primary);
  }

  @override
  bool shouldRepaint(covariant DomTreePainter oldDelegate) {
    return oldDelegate.primary != primary ||
        oldDelegate.success != success ||
        oldDelegate.border != border;
  }
}

/// Code Diff & Multi-File Churn Heatmap Painter for Batch 11.
class CodeDiffHeatmapPainter extends CustomPainter {
  const CodeDiffHeatmapPainter({
    required this.primary,
    required this.success,
    required this.accent,
    required this.border,
  });

  final Color primary;
  final Color success;
  final Color accent;
  final Color border;

  @override
  void paint(Canvas canvas, Size size) {
    const rows = 4;
    const cols = 10;
    final cellW = (size.width - 24) / cols;
    final cellH = (size.height - 20) / rows;
    final intensities = [
      0, 1, 2, 0, 1, 3, 2, 0, 1, 1,
      1, 2, 2, 1, 0, 1, 3, 2, 0, 1,
      0, 0, 1, 2, 2, 0, 1, 1, 3, 0,
      1, 1, 0, 1, 3, 2, 0, 1, 2, 1,
    ];
    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        final v = intensities[r * cols + c];
        final color = v == 0
            ? border.withValues(alpha: 0.35)
            : (v == 1
                ? primary.withValues(alpha: 0.65)
                : (v == 2 ? success.withValues(alpha: 0.85) : accent.withValues(alpha: 0.85)));
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(12 + c * cellW + 2, 10 + r * cellH + 2, cellW - 4, cellH - 4),
            const Radius.circular(4),
          ),
          Paint()..color = color,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant CodeDiffHeatmapPainter oldDelegate) {
    return oldDelegate.primary != primary ||
        oldDelegate.success != success ||
        oldDelegate.accent != accent;
  }
}

/// CI/CD Pipeline Stage Flow Painter for Batch 11.
class CiPipelineStagePainter extends CustomPainter {
  const CiPipelineStagePainter({
    required this.primary,
    required this.success,
    required this.warning,
    required this.border,
    required this.surface,
  });

  final Color primary;
  final Color success;
  final Color warning;
  final Color border;
  final Color surface;

  @override
  void paint(Canvas canvas, Size size) {
    final stages = [
      (Offset(size.width * 0.14, size.height * 0.5), success),
      (Offset(size.width * 0.38, size.height * 0.5), success),
      (Offset(size.width * 0.62, size.height * 0.5), primary),
      (Offset(size.width * 0.86, size.height * 0.5), warning),
    ];

    for (int i = 0; i < stages.length - 1; i++) {
      canvas.drawLine(
        stages[i].$1,
        stages[i + 1].$1,
        Paint()
          ..strokeWidth = 2.0
          ..color = border,
      );
    }

    for (final s in stages) {
      canvas.drawCircle(s.$1, 14, Paint()..color = surface);
      canvas.drawCircle(
        s.$1,
        14,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.4
          ..color = s.$2,
      );
      canvas.drawCircle(s.$1, 5, Paint()..color = s.$2);
    }
  }

  @override
  bool shouldRepaint(covariant CiPipelineStagePainter oldDelegate) {
    return oldDelegate.primary != primary ||
        oldDelegate.success != success ||
        oldDelegate.warning != warning;
  }
}

/// Source Credibility & Domain Authority Scorer Painter for Batch 12.
class SourceCredibilityPainter extends CustomPainter {
  const SourceCredibilityPainter({
    required this.primary,
    required this.success,
    required this.warning,
    required this.border,
  });

  final Color primary;
  final Color success;
  final Color warning;
  final Color border;

  @override
  void paint(Canvas canvas, Size size) {
    final scores = [0.96, 0.91, 0.84, 0.62, 0.94, 0.78];
    final rowH = (size.height - 16) / scores.length;
    for (int i = 0; i < scores.length; i++) {
      final y = 8 + i * rowH + 3;
      final trackRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(10, y, size.width - 20, rowH - 6),
        const Radius.circular(4),
      );
      canvas.drawRRect(trackRect, Paint()..color = border.withValues(alpha: 0.35));

      final fillColor = scores[i] >= 0.9
          ? success
          : (scores[i] >= 0.75 ? primary : warning);
      final fillRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(10, y, (size.width - 20) * scores[i], rowH - 6),
        const Radius.circular(4),
      );
      canvas.drawRRect(fillRect, Paint()..color = fillColor);
    }
  }

  @override
  bool shouldRepaint(covariant SourceCredibilityPainter oldDelegate) {
    return oldDelegate.primary != primary ||
        oldDelegate.success != success ||
        oldDelegate.warning != warning;
  }
}

/// Citation Network Centrality & Co-Citation Web Painter for Batch 12.
class CitationWebPainter extends CustomPainter {
  const CitationWebPainter({
    required this.primary,
    required this.success,
    required this.accent,
    required this.border,
    required this.surface,
  });

  final Color primary;
  final Color success;
  final Color accent;
  final Color border;
  final Color surface;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width * 0.5, size.height * 0.5);
    final peers = [
      (Offset(size.width * 0.16, size.height * 0.24), success),
      (Offset(size.width * 0.84, size.height * 0.24), primary),
      (Offset(size.width * 0.14, size.height * 0.76), primary),
      (Offset(size.width * 0.86, size.height * 0.76), accent),
      (Offset(size.width * 0.50, size.height * 0.14), success),
    ];

    final edgePaint = Paint()
      ..strokeWidth = 1.4
      ..color = border;
    for (final p in peers) {
      canvas.drawLine(center, p.$1, edgePaint);
      canvas.drawCircle(p.$1, 10, Paint()..color = surface);
      canvas.drawCircle(
        p.$1,
        10,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = p.$2,
      );
    }
    canvas.drawCircle(center, 15, Paint()..color = primary);
  }

  @override
  bool shouldRepaint(covariant CitationWebPainter oldDelegate) {
    return oldDelegate.primary != primary ||
        oldDelegate.success != success ||
        oldDelegate.accent != accent;
  }
}

/// dbt Model & SQL Transformation Lineage Graph Painter for Batch 13.
class SqlLineagePainter extends CustomPainter {
  const SqlLineagePainter({
    required this.primary,
    required this.success,
    required this.warning,
    required this.border,
    required this.surface,
  });

  final Color primary;
  final Color success;
  final Color warning;
  final Color border;
  final Color surface;

  @override
  void paint(Canvas canvas, Size size) {
    final sources = [
      Offset(size.width * 0.14, size.height * 0.28),
      Offset(size.width * 0.14, size.height * 0.72),
    ];
    final staging = Offset(size.width * 0.48, size.height * 0.5);
    final marts = [
      (Offset(size.width * 0.84, size.height * 0.28), success),
      (Offset(size.width * 0.84, size.height * 0.72), warning),
    ];

    final edge = Paint()
      ..strokeWidth = 1.6
      ..color = border;

    for (final s in sources) {
      canvas.drawLine(s, staging, edge);
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromCenter(center: s, width: 34, height: 18), const Radius.circular(5)),
        Paint()..color = surface,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromCenter(center: s, width: 34, height: 18), const Radius.circular(5)),
        Paint()..style = PaintingStyle.stroke..strokeWidth = 1.6..color = primary,
      );
    }
    for (final m in marts) {
      canvas.drawLine(staging, m.$1, edge);
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromCenter(center: m.$1, width: 34, height: 18), const Radius.circular(5)),
        Paint()..color = surface,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromCenter(center: m.$1, width: 34, height: 18), const Radius.circular(5)),
        Paint()..style = PaintingStyle.stroke..strokeWidth = 1.6..color = m.$2,
      );
    }
    canvas.drawCircle(staging, 13, Paint()..color = primary);
  }

  @override
  bool shouldRepaint(covariant SqlLineagePainter oldDelegate) {
    return oldDelegate.primary != primary ||
        oldDelegate.success != success ||
        oldDelegate.warning != warning;
  }
}

/// Real-Time Metric Anomaly & Z-Score Confidence Band Painter for Batch 13.
class AnomalyBandPainter extends CustomPainter {
  const AnomalyBandPainter({
    required this.primary,
    required this.accent,
    required this.border,
  });

  final Color primary;
  final Color accent;
  final Color border;

  @override
  void paint(Canvas canvas, Size size) {
    final bandRect = Rect.fromLTWH(0, size.height * 0.28, size.width, size.height * 0.44);
    canvas.drawRect(bandRect, Paint()..color = primary.withValues(alpha: 0.12));

    final points = [0.54, 0.48, 0.52, 0.44, 0.50, 0.14, 0.49, 0.53];
    final path = Path();
    for (int i = 0; i < points.length; i++) {
      final x = (i / (points.length - 1)) * (size.width - 16) + 8;
      final y = points[i] * size.height;
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..color = primary,
    );

    final spikeX = (5 / (points.length - 1)) * (size.width - 16) + 8;
    final spikeY = points[5] * size.height;
    canvas.drawCircle(Offset(spikeX, spikeY), 5.5, Paint()..color = accent);
    canvas.drawLine(
      Offset(0, size.height * 0.5),
      Offset(size.width, size.height * 0.5),
      Paint()..strokeWidth = 1.0..color = border,
    );
  }

  @override
  bool shouldRepaint(covariant AnomalyBandPainter oldDelegate) {
    return oldDelegate.primary != primary || oldDelegate.accent != accent;
  }
}

/// Deal Pipeline Kanban & Win-Probability Funnel Painter for Batch 14.
class DealPipelinePainter extends CustomPainter {
  const DealPipelinePainter({
    required this.primary,
    required this.success,
    required this.warning,
    required this.border,
  });

  final Color primary;
  final Color success;
  final Color warning;
  final Color border;

  @override
  void paint(Canvas canvas, Size size) {
    final stages = [
      (0.92, primary),
      (0.74, primary),
      (0.56, warning),
      (0.38, success),
    ];
    final rowH = (size.height - 16) / stages.length;
    for (int i = 0; i < stages.length; i++) {
      final y = 8 + i * rowH + 3;
      final w = (size.width - 20) * stages[i].$1;
      final x = 10 + ((size.width - 20) - w) * 0.5;
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromLTWH(x, y, w, rowH - 6), const Radius.circular(6)),
        Paint()..color = stages[i].$2.withValues(alpha: 0.85),
      );
    }
    canvas.drawLine(
      Offset(10, size.height - 4),
      Offset(size.width - 10, size.height - 4),
      Paint()..strokeWidth = 1.0..color = border,
    );
  }

  @override
  bool shouldRepaint(covariant DealPipelinePainter oldDelegate) {
    return oldDelegate.primary != primary ||
        oldDelegate.success != success ||
        oldDelegate.warning != warning;
  }
}

/// Buying-Intent Signal & Job-Change Radar Painter for Batch 14.
class IntentSignalPainter extends CustomPainter {
  const IntentSignalPainter({
    required this.primary,
    required this.success,
    required this.accent,
    required this.border,
  });

  final Color primary;
  final Color success;
  final Color accent;
  final Color border;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width * 0.5, size.height * 0.5);
    final maxR = math.min(size.width, size.height) * 0.42;
    for (final factor in [0.35, 0.68, 1.0]) {
      canvas.drawCircle(
        center,
        maxR * factor,
        Paint()..style = PaintingStyle.stroke..strokeWidth = 1.2..color = border,
      );
    }
    final blips = [
      (Offset(center.dx - maxR * 0.52, center.dy - maxR * 0.36), success),
      (Offset(center.dx + maxR * 0.48, center.dy - maxR * 0.42), accent),
      (Offset(center.dx + maxR * 0.28, center.dy + maxR * 0.50), primary),
      (Offset(center.dx - maxR * 0.34, center.dy + maxR * 0.38), success),
    ];
    for (final b in blips) {
      canvas.drawCircle(b.$1, 5.5, Paint()..color = b.$2);
    }
    canvas.drawCircle(center, 4, Paint()..color = primary);
  }

  @override
  bool shouldRepaint(covariant IntentSignalPainter oldDelegate) {
    return oldDelegate.primary != primary ||
        oldDelegate.success != success ||
        oldDelegate.accent != accent;
  }
}

/// Live Voice Waveform & Turn-Taking Barge-In Painter for Batch 15.
class VoiceWaveformPainter extends CustomPainter {
  const VoiceWaveformPainter({
    required this.primary,
    required this.success,
    required this.border,
  });

  final Color primary;
  final Color success;
  final Color border;

  @override
  void paint(Canvas canvas, Size size) {
    final amps = [
      0.22, 0.45, 0.78, 0.52, 0.90, 0.64, 0.35, 0.82,
      0.48, 0.28, 0.70, 0.94, 0.60, 0.40, 0.74, 0.30,
    ];
    final step = (size.width - 20) / amps.length;
    final midY = size.height * 0.5;
    for (int i = 0; i < amps.length; i++) {
      final x = 10 + i * step + step * 0.25;
      final h = (size.height - 20) * amps[i];
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(x, midY), width: step * 0.5, height: h),
          const Radius.circular(3),
        ),
        Paint()..color = i >= 10 ? success : primary,
      );
    }
    canvas.drawLine(
      Offset(8, midY),
      Offset(size.width - 8, midY),
      Paint()..strokeWidth = 1.0..color = border,
    );
  }

  @override
  bool shouldRepaint(covariant VoiceWaveformPainter oldDelegate) {
    return oldDelegate.primary != primary || oldDelegate.success != success;
  }
}

/// Support Ticket Deflection & FCR Trend Painter for Batch 15.
class TicketDeflectionPainter extends CustomPainter {
  const TicketDeflectionPainter({
    required this.primary,
    required this.success,
    required this.warning,
    required this.border,
  });

  final Color primary;
  final Color success;
  final Color warning;
  final Color border;

  @override
  void paint(Canvas canvas, Size size) {
    final pts = [0.68, 0.62, 0.54, 0.48, 0.39, 0.31, 0.24, 0.18];
    final path = Path();
    for (int i = 0; i < pts.length; i++) {
      final x = (i / (pts.length - 1)) * (size.width - 20) + 10;
      final y = pts[i] * (size.height - 20) + 10;
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..color = success,
    );
    canvas.drawCircle(Offset(size.width - 10, pts.last * (size.height - 20) + 10), 5, Paint()..color = primary);
    canvas.drawLine(
      Offset(10, size.height - 10),
      Offset(size.width - 10, size.height - 10),
      Paint()..strokeWidth = 1.1..color = border,
    );
  }

  @override
  bool shouldRepaint(covariant TicketDeflectionPainter oldDelegate) {
    return oldDelegate.primary != primary || oldDelegate.success != success;
  }
}

/// Legal Contract Redline & Clause Risk Heatmap Painter for Batch 16.
class ContractRedlinePainter extends CustomPainter {
  const ContractRedlinePainter({required this.primary, required this.accent, required this.success, required this.border});
  final Color primary, accent, success, border;
  @override
  void paint(Canvas canvas, Size size) {
    final blocks = [(0.82, success), (0.55, accent), (0.90, primary), (0.40, accent), (0.76, success)];
    final rowH = (size.height - 16) / blocks.length;
    for (int i = 0; i < blocks.length; i++) {
      final y = 8 + i * rowH + 3;
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(10, y, size.width - 20, rowH - 6), const Radius.circular(4)), Paint()..color = border.withValues(alpha: 0.3));
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(10, y, (size.width - 20) * blocks[i].$1, rowH - 6), const Radius.circular(4)), Paint()..color = blocks[i].$2);
    }
  }
  @override
  bool shouldRepaint(covariant ContractRedlinePainter oldDelegate) => oldDelegate.primary != primary;
}

/// SRE Incident War-Room Timeline Painter for Batch 17.
class IncidentTimelinePainter extends CustomPainter {
  const IncidentTimelinePainter({required this.primary, required this.accent, required this.success, required this.border, required this.surface});
  final Color primary, accent, success, border, surface;
  @override
  void paint(Canvas canvas, Size size) {
    final pts = [(0.14, accent), (0.38, primary), (0.62, primary), (0.86, success)];
    canvas.drawLine(Offset(size.width * 0.14, size.height * 0.5), Offset(size.width * 0.86, size.height * 0.5), Paint()..strokeWidth = 2..color = border);
    for (final p in pts) {
      final o = Offset(size.width * p.$1, size.height * 0.5);
      canvas.drawCircle(o, 11, Paint()..color = surface);
      canvas.drawCircle(o, 11, Paint()..style = PaintingStyle.stroke..strokeWidth = 2.2..color = p.$2);
      canvas.drawCircle(o, 4, Paint()..color = p.$2);
    }
  }
  @override
  bool shouldRepaint(covariant IncidentTimelinePainter oldDelegate) => oldDelegate.primary != primary;
}

/// Treasury Cashflow & AP/AR Reconciliation Painter for Batch 18.
class TreasuryCashflowPainter extends CustomPainter {
  const TreasuryCashflowPainter({required this.primary, required this.success, required this.warning, required this.border});
  final Color primary, success, warning, border;
  @override
  void paint(Canvas canvas, Size size) {
    final vals = [0.45, 0.58, 0.52, 0.72, 0.68, 0.86, 0.92];
    final path = Path();
    for (int i = 0; i < vals.length; i++) {
      final x = 10 + (i / (vals.length - 1)) * (size.width - 20);
      final y = size.height - 12 - vals[i] * (size.height - 24);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    canvas.drawPath(path, Paint()..style = PaintingStyle.stroke..strokeWidth = 2.4..color = success);
    canvas.drawLine(Offset(10, size.height - 12), Offset(size.width - 10, size.height - 12), Paint()..strokeWidth = 1.1..color = border);
  }
  @override
  bool shouldRepaint(covariant TreasuryCashflowPainter oldDelegate) => oldDelegate.success != success;
}

/// Marketing Content & SEO Funnel Painter for Batch 19.
class ContentFunnelPainter extends CustomPainter {
  const ContentFunnelPainter({required this.primary, required this.success, required this.warning, required this.border});
  final Color primary, success, warning, border;
  @override
  void paint(Canvas canvas, Size size) {
    final bars = [(0.94, primary), (0.72, primary), (0.48, warning), (0.28, success)];
    final rowH = (size.height - 16) / bars.length;
    for (int i = 0; i < bars.length; i++) {
      final w = (size.width - 20) * bars[i].$1;
      final x = 10 + ((size.width - 20) - w) * 0.5;
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(x, 8 + i * rowH + 2, w, rowH - 4), const Radius.circular(5)), Paint()..color = bars[i].$2);
    }
  }
  @override
  bool shouldRepaint(covariant ContentFunnelPainter oldDelegate) => oldDelegate.primary != primary;
}

/// Candidate Rubric & Interview Signal Radar Painter for Batch 20.
class CandidateRadarPainter extends CustomPainter {
  const CandidateRadarPainter({required this.primary, required this.success, required this.border});
  final Color primary, success, border;
  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width * 0.5, size.height * 0.5);
    final r = math.min(size.width, size.height) * 0.4;
    for (final f in [0.4, 0.7, 1.0]) {
      canvas.drawCircle(c, r * f, Paint()..style = PaintingStyle.stroke..strokeWidth = 1.1..color = border);
    }
    final poly = Path()
      ..moveTo(c.dx, c.dy - r * 0.88)
      ..lineTo(c.dx + r * 0.78, c.dy)
      ..lineTo(c.dx, c.dy + r * 0.72)
      ..lineTo(c.dx - r * 0.84, c.dy)
      ..close();
    canvas.drawPath(poly, Paint()..color = primary.withValues(alpha: 0.25));
    canvas.drawPath(poly, Paint()..style = PaintingStyle.stroke..strokeWidth = 2..color = success);
  }
  @override
  bool shouldRepaint(covariant CandidateRadarPainter oldDelegate) => oldDelegate.primary != primary;
}

/// Supply Chain & Supplier Mesh Painter for Batch 21.
class SupplyChainMeshPainter extends CustomPainter {
  const SupplyChainMeshPainter({required this.primary, required this.success, required this.warning, required this.border, required this.surface});
  final Color primary, success, warning, border, surface;
  @override
  void paint(Canvas canvas, Size size) {
    final left = [Offset(size.width * 0.16, size.height * 0.26), Offset(size.width * 0.16, size.height * 0.74)];
    final mid = Offset(size.width * 0.50, size.height * 0.50);
    final right = [(Offset(size.width * 0.84, size.height * 0.26), success), (Offset(size.width * 0.84, size.height * 0.74), warning)];
    for (final l in left) {
      canvas.drawLine(l, mid, Paint()..strokeWidth = 1.6..color = border);
      canvas.drawCircle(l, 9, Paint()..color = primary);
    }
    for (final r in right) {
      canvas.drawLine(mid, r.$1, Paint()..strokeWidth = 1.6..color = border);
      canvas.drawCircle(r.$1, 9, Paint()..color = r.$2);
    }
    canvas.drawCircle(mid, 13, Paint()..color = surface);
    canvas.drawCircle(mid, 13, Paint()..style = PaintingStyle.stroke..strokeWidth = 2.2..color = primary);
  }
  @override
  bool shouldRepaint(covariant SupplyChainMeshPainter oldDelegate) => oldDelegate.primary != primary;
}

/// Multi-Node Consensus Vote & Judge Rubric Painter for Batch 22.
class ConsensusVotePainter extends CustomPainter {
  const ConsensusVotePainter({required this.primary, required this.success, required this.accent, required this.border});
  final Color primary, success, accent, border;
  @override
  void paint(Canvas canvas, Size size) {
    final votes = [0.88, 0.92, 0.84, 0.96, 0.42];
    final w = (size.width - 28) / votes.length;
    for (int i = 0; i < votes.length; i++) {
      final h = (size.height - 20) * votes[i];
      final color = votes[i] > 0.8 ? success : accent;
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(14 + i * w + 4, size.height - 10 - h, w - 8, h), const Radius.circular(4)), Paint()..color = color);
    }
    canvas.drawLine(Offset(10, size.height - 10), Offset(size.width - 10, size.height - 10), Paint()..strokeWidth = 1.1..color = border);
  }
  @override
  bool shouldRepaint(covariant ConsensusVotePainter oldDelegate) => oldDelegate.success != success;
}

/// Evals Studio & A/B Model Arena Matrix Painter for Batch 23.
class EvalMatrixPainter extends CustomPainter {
  const EvalMatrixPainter({required this.primary, required this.success, required this.warning, required this.border});
  final Color primary, success, warning, border;
  @override
  void paint(Canvas canvas, Size size) {
    const rows = 4, cols = 6;
    final cw = (size.width - 20) / cols;
    final ch = (size.height - 16) / rows;
    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        final color = (r + c) % 5 == 0 ? warning : ((r + c) % 2 == 0 ? success : primary);
        canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(10 + c * cw + 2, 8 + r * ch + 2, cw - 4, ch - 4), const Radius.circular(4)), Paint()..color = color.withValues(alpha: 0.78));
      }
    }
  }
  @override
  bool shouldRepaint(covariant EvalMatrixPainter oldDelegate) => oldDelegate.primary != primary;
}

/// Canary Rollout & Shadow Traffic Split Painter for Batch 24.
class CanaryRolloutPainter extends CustomPainter {
  const CanaryRolloutPainter({required this.primary, required this.success, required this.warning, required this.border});
  final Color primary, success, warning, border;
  @override
  void paint(Canvas canvas, Size size) {
    final steps = [0.05, 0.15, 0.35, 0.65, 1.0];
    final path = Path();
    for (int i = 0; i < steps.length; i++) {
      final x = 10 + (i / (steps.length - 1)) * (size.width - 20);
      final y = size.height - 10 - steps[i] * (size.height - 20);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    canvas.drawPath(path, Paint()..style = PaintingStyle.stroke..strokeWidth = 2.5..color = primary);
    canvas.drawCircle(Offset(size.width - 10, 10), 5, Paint()..color = success);
    canvas.drawLine(Offset(10, size.height - 10), Offset(size.width - 10, size.height - 10), Paint()..strokeWidth = 1..color = border);
  }
  @override
  bool shouldRepaint(covariant CanaryRolloutPainter oldDelegate) => oldDelegate.primary != primary;
}

/// FinOps Token Burn & Budget Cap Painter for Batch 25.
class FinopsBurnPainter extends CustomPainter {
  const FinopsBurnPainter({required this.primary, required this.success, required this.warning, required this.border});
  final Color primary, success, warning, border;
  @override
  void paint(Canvas canvas, Size size) {
    final capY = size.height * 0.25;
    canvas.drawLine(Offset(10, capY), Offset(size.width - 10, capY), Paint()..strokeWidth = 1.5..color = warning);
    final vals = [0.20, 0.32, 0.44, 0.56, 0.61, 0.68];
    final bw = (size.width - 24) / vals.length;
    for (int i = 0; i < vals.length; i++) {
      final h = (size.height - 20) * vals[i];
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(12 + i * bw + 3, size.height - 10 - h, bw - 6, h), const Radius.circular(4)), Paint()..color = primary);
    }
  }
  @override
  bool shouldRepaint(covariant FinopsBurnPainter oldDelegate) => oldDelegate.primary != primary;
}

/// Observability p50/p95/p99 Latency Heatmap Painter for Batch 26.
class LatencyHeatmapPainter extends CustomPainter {
  const LatencyHeatmapPainter({required this.primary, required this.success, required this.accent, required this.border});
  final Color primary, success, accent, border;
  @override
  void paint(Canvas canvas, Size size) {
    const rows = 5, cols = 8;
    final cw = (size.width - 20) / cols;
    final ch = (size.height - 16) / rows;
    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        final col = (r == 0 && c == 5) ? accent : (r < 2 ? primary : success);
        canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(10 + c * cw + 2, 8 + r * ch + 2, cw - 4, ch - 4), const Radius.circular(3)), Paint()..color = col.withValues(alpha: 0.75));
      }
    }
  }
  @override
  bool shouldRepaint(covariant LatencyHeatmapPainter oldDelegate) => oldDelegate.primary != primary;
}

/// Zero-Trust Security Shield & PII Redaction Painter for Batch 27.
class SecurityShieldPainter extends CustomPainter {
  const SecurityShieldPainter({required this.primary, required this.success, required this.accent, required this.border});
  final Color primary, success, accent, border;
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width * 0.5, cy = size.height * 0.5;
    final r = math.min(size.width, size.height) * 0.38;
    canvas.drawCircle(Offset(cx, cy), r, Paint()..color = success.withValues(alpha: 0.14));
    canvas.drawCircle(Offset(cx, cy), r, Paint()..style = PaintingStyle.stroke..strokeWidth = 2.4..color = success);
    canvas.drawCircle(Offset(cx, cy), r * 0.55, Paint()..style = PaintingStyle.stroke..strokeWidth = 1.6..color = primary);
    canvas.drawCircle(Offset(cx, cy), 6, Paint()..color = success);
  }
  @override
  bool shouldRepaint(covariant SecurityShieldPainter oldDelegate) => oldDelegate.success != success;
}

/// Immutable SOC 2 / HIPAA Audit Ledger Painter for Batch 28.
class AuditLedgerPainter extends CustomPainter {
  const AuditLedgerPainter({required this.primary, required this.success, required this.border});
  final Color primary, success, border;
  @override
  void paint(Canvas canvas, Size size) {
    final bw = (size.width - 40) / 4;
    for (int i = 0; i < 4; i++) {
      final x = 12 + i * (bw + 6);
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(x, size.height * 0.3, bw, size.height * 0.4), const Radius.circular(6)), Paint()..color = primary.withValues(alpha: 0.2));
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(x, size.height * 0.3, bw, size.height * 0.4), const Radius.circular(6)), Paint()..style = PaintingStyle.stroke..strokeWidth = 1.8..color = success);
    }
  }
  @override
  bool shouldRepaint(covariant AuditLedgerPainter oldDelegate) => oldDelegate.success != success;
}

/// Developer SDK & Webhook Traffic Painter for Batch 29.
class SdkTrafficPainter extends CustomPainter {
  const SdkTrafficPainter({required this.primary, required this.success, required this.warning, required this.border});
  final Color primary, success, warning, border;
  @override
  void paint(Canvas canvas, Size size) {
    final pts = [0.35, 0.52, 0.48, 0.74, 0.66, 0.88, 0.82, 0.94];
    final path = Path();
    for (int i = 0; i < pts.length; i++) {
      final x = 10 + (i / (pts.length - 1)) * (size.width - 20);
      final y = size.height - 12 - pts[i] * (size.height - 24);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    canvas.drawPath(path, Paint()..style = PaintingStyle.stroke..strokeWidth = 2.4..color = primary);
    canvas.drawLine(Offset(10, size.height - 12), Offset(size.width - 10, size.height - 12), Paint()..strokeWidth = 1..color = border);
  }
  @override
  bool shouldRepaint(covariant SdkTrafficPainter oldDelegate) => oldDelegate.primary != primary;
}

/// White-Label Client Portal & Milestone Readiness Painter for Batch 30.
class WhiteLabelPreviewPainter extends CustomPainter {
  const WhiteLabelPreviewPainter({required this.primary, required this.success, required this.border, required this.surface});
  final Color primary, success, border, surface;
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(10, 10, size.width - 20, size.height - 20), const Radius.circular(8)), Paint()..color = surface);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(10, 10, size.width - 20, size.height - 20), const Radius.circular(8)), Paint()..style = PaintingStyle.stroke..strokeWidth = 1.6..color = border);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(18, 18, size.width * 0.22, size.height - 36), const Radius.circular(5)), Paint()..color = primary.withValues(alpha: 0.25));
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(size.width * 0.28, 18, size.width * 0.62, 24), const Radius.circular(5)), Paint()..color = success.withValues(alpha: 0.3));
  }
  @override
  bool shouldRepaint(covariant WhiteLabelPreviewPainter oldDelegate) => oldDelegate.primary != primary;
}
