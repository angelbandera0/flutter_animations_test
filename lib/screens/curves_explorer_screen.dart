import 'dart:math' as math;
import 'package:flutter/material.dart';

class CurvesExplorerScreen extends StatefulWidget {
  const CurvesExplorerScreen({super.key});

  @override
  State<CurvesExplorerScreen> createState() => _CurvesExplorerScreenState();
}

class _CurvesExplorerScreenState extends State<CurvesExplorerScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  int _selectedIndex = 0;
  bool _running = false;

  final List<MapEntry<String, Curve>> _curves = [
    MapEntry('linear', Curves.linear),
    MapEntry('easeIn', Curves.easeIn),
    MapEntry('easeOut', Curves.easeOut),
    MapEntry('easeInOut', Curves.easeInOut),
    MapEntry('easeInBack', Curves.easeInBack),
    MapEntry('easeOutBack', Curves.easeOutBack),
    MapEntry('easeInOutBack', Curves.easeInOutBack),
    MapEntry('bounceIn', Curves.bounceIn),
    MapEntry('bounceOut', Curves.bounceOut),
    MapEntry('bounceInOut', Curves.bounceInOut),
    MapEntry('elasticIn', Curves.elasticIn),
    MapEntry('elasticOut', Curves.elasticOut),
    MapEntry('elasticInOut', Curves.elasticInOut),
    MapEntry('fastLinearToSlowEaseIn', Curves.fastLinearToSlowEaseIn),
    MapEntry('decelerate', Curves.decelerate),
    MapEntry('slowMiddle', Curves.slowMiddle),
  ];

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Curve get _currentCurve => _curves[_selectedIndex].value;
  String get _currentName => _curves[_selectedIndex].key;

  void _play() {
    setState(() => _running = true);
    _ctrl.forward(from: 0).then((_) {
      if (mounted) setState(() => _running = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              const Icon(Icons.show_chart, color: Color(0xFF6C63FF), size: 20),
              const SizedBox(width: 8),
              const Text(
                'Explorador de Curvas',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A2E),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFF6C63FF).withOpacity(0.3)),
                ),
                child: const Text(
                  '16 curvas',
                  style: TextStyle(color: Color(0xFF6C63FF), fontSize: 11),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _buildCurveGraph(),
        _buildBallDemo(),
        Expanded(child: _buildCurveList()),
      ],
    );
  }

  Widget _buildCurveGraph() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      height: 150,
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: AnimatedBuilder(
              animation: _ctrl,
              builder: (_, __) => CustomPaint(
                size: Size.infinite,
                painter: _CurveGraphPainter(
                  curve: _currentCurve,
                  progress: _ctrl.value,
                ),
              ),
            ),
          ),
          Positioned(
            top: 10,
            left: 16,
            child: Text(
              'Curves.$_currentName',
              style: const TextStyle(
                color: Color(0xFF6C63FF),
                fontSize: 12,
                fontWeight: FontWeight.w700,
                fontFamily: 'monospace',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBallDemo() {
    return Container(
      height: 80,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Row(
        children: [
          const SizedBox(width: 14),
          const Icon(Icons.arrow_forward, color: Colors.white12, size: 14),
          Expanded(
            child: AnimatedBuilder(
              animation: _ctrl,
              builder: (_, child) {
                final curved = CurvedAnimation(
                  parent: _ctrl,
                  curve: _currentCurve,
                );
                return Align(
                  alignment: Alignment(-1.0 + curved.value * 2.0, 0),
                  child: child,
                );
              },
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  gradient: const RadialGradient(
                    center: Alignment(-0.3, -0.3),
                    colors: [Color(0xFFAA97FF), Color(0xFF6C63FF)],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6C63FF).withOpacity(0.5),
                      blurRadius: 12,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const Icon(Icons.flag, color: Color(0xFF4CAF50), size: 16),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: _running ? null : _play,
            child: Container(
              width: 42,
              height: 42,
              margin: const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(
                color: _running
                    ? Colors.white.withOpacity(0.05)
                    : const Color(0xFF6C63FF).withOpacity(0.2),
                shape: BoxShape.circle,
                border: Border.all(
                  color: _running
                      ? Colors.white12
                      : const Color(0xFF6C63FF).withOpacity(0.5),
                ),
              ),
              child: Icon(
                _running ? Icons.hourglass_top : Icons.play_arrow_rounded,
                color: _running ? Colors.white24 : const Color(0xFF6C63FF),
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurveList() {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      itemCount: _curves.length,
      itemBuilder: (_, i) {
        final isSelected = i == _selectedIndex;
        final entry = _curves[i];
        return GestureDetector(
          onTap: () {
            setState(() => _selectedIndex = i);
            _play();
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.only(bottom: 6),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFF6C63FF).withOpacity(0.12)
                  : const Color(0xFF1A1A2E),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: isSelected
                    ? const Color(0xFF6C63FF).withOpacity(0.5)
                    : Colors.white.withOpacity(0.05),
              ),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 60,
                  height: 28,
                  child: CustomPaint(
                    painter: _MiniCurvePainter(
                      curve: entry.value,
                      color: isSelected
                          ? const Color(0xFF6C63FF)
                          : Colors.white24,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  'Curves.${entry.key}',
                  style: TextStyle(
                    color: isSelected
                        ? const Color(0xFF6C63FF)
                        : Colors.white70,
                    fontSize: 12,
                    fontWeight:
                        isSelected ? FontWeight.w700 : FontWeight.w400,
                    fontFamily: 'monospace',
                  ),
                ),
                if (isSelected) ...[
                  const Spacer(),
                  const Icon(Icons.check_rounded,
                      color: Color(0xFF6C63FF), size: 16),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CurveGraphPainter extends CustomPainter {
  final Curve curve;
  final double progress;

  _CurveGraphPainter({required this.curve, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = Colors.white.withOpacity(0.05)
      ..strokeWidth = 1;

    for (int i = 1; i < 4; i++) {
      final x = size.width * i / 4;
      final y = size.height * i / 4;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final curvePaint = Paint()
      ..color = const Color(0xFF6C63FF)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    bool started = false;

    for (double t = 0; t <= 1.0; t += 0.005) {
      double y;
      try {
        y = curve.transform(t);
      } catch (_) {
        y = t;
      }
      final px = t * size.width;
      final py = size.height - y.clamp(-0.5, 1.5) * size.height;

      if (!started) {
        path.moveTo(px, py);
        started = true;
      } else {
        path.lineTo(px, py);
      }
    }
    canvas.drawPath(path, curvePaint);

    if (progress > 0 && progress < 1.0) {
      double y;
      try {
        y = curve.transform(progress.clamp(0.0, 1.0));
      } catch (_) {
        y = progress;
      }
      final px = progress * size.width;
      final py = size.height - y.clamp(-0.5, 1.5) * size.height;

      canvas.drawCircle(
        Offset(px, py),
        6,
        Paint()..color = const Color(0xFFE91E63),
      );
      canvas.drawCircle(
        Offset(px, py),
        3,
        Paint()..color = Colors.white,
      );
    }
  }

  @override
  bool shouldRepaint(_CurveGraphPainter old) =>
      old.progress != progress || old.curve != curve;
}

class _MiniCurvePainter extends CustomPainter {
  final Curve curve;
  final Color color;

  _MiniCurvePainter({required this.curve, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    bool started = false;

    for (double t = 0; t <= 1.0; t += 0.02) {
      double y;
      try {
        y = curve.transform(t);
      } catch (_) {
        y = t;
      }
      final px = t * size.width;
      final py = size.height - y.clamp(-0.3, 1.3) * size.height;

      if (!started) {
        path.moveTo(px, py);
        started = true;
      } else {
        path.lineTo(px, py);
      }
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_MiniCurvePainter old) => old.color != color;
}
