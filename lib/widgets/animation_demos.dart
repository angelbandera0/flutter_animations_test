import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';

class AnimationDemoWidget extends StatelessWidget {
  final String lessonId;

  const AnimationDemoWidget({super.key, required this.lessonId});

  @override
  Widget build(BuildContext context) {
    switch (lessonId) {
      case 'b1':
        return const _AnimatedContainerDemo();
      case 'b2':
        return const _AnimatedOpacityDemo();
      case 'b3':
        return const _AnimatedAlignDemo();
      case 'b4':
        return const _TweenBuilderDemo();
      case 'i1':
        return const _ControllerDemo();
      case 'i2':
        return const _TweenCurveDemo();
      case 'i3':
        return const _TransitionWidgetsDemo();
      case 'i4':
        return const _HeroDemo();
      case 'a1':
        return const _StaggeredDemo();
      case 'a2':
        return const _CustomPainterDemo();
      case 'a3':
        return const _RouteTransitionDemo();
      case 'a4':
        return const _PhysicsDemo();
      case 'e1':
        return const _RiveDemo();
      case 'e2':
        return const _FlutterAnimateDemo();
      case 'e3':
        return const _ShaderDemo();
      case 'e4':
        return const _MagneticDemo();
      default:
        return const Center(child: Text('Demo no disponible'));
    }
  }
}

// ─── BÁSICO ──────────────────────────────────────────────────────────────────

class _AnimatedContainerDemo extends StatefulWidget {
  const _AnimatedContainerDemo();
  @override
  State<_AnimatedContainerDemo> createState() => _AnimatedContainerDemoState();
}

class _AnimatedContainerDemoState extends State<_AnimatedContainerDemo> {
  bool _big = false;
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      GestureDetector(
        onTap: () => setState(() => _big = !_big),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOut,
          width: _big ? 180 : 80,
          height: _big ? 180 : 80,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: _big
                  ? [const Color(0xFF9C27B0), const Color(0xFFE91E63)]
                  : [const Color(0xFF2196F3), const Color(0xFF6C63FF)],
            ),
            borderRadius: BorderRadius.circular(_big ? 90 : 12),
            boxShadow: [
              BoxShadow(
                color: (_big ? const Color(0xFF9C27B0) : const Color(0xFF2196F3))
                    .withOpacity(0.4),
                blurRadius: 20,
              ),
            ],
          ),
          child: const Center(
            child: Icon(Icons.touch_app_rounded, color: Colors.white, size: 32),
          ),
        ),
      ),
      const SizedBox(height: 16),
      Text(
        _big ? 'Toca para encoger' : 'Toca para expandir',
        style: const TextStyle(color: Colors.white54, fontSize: 13),
      ),
    ]);
  }
}

class _AnimatedOpacityDemo extends StatefulWidget {
  const _AnimatedOpacityDemo();
  @override
  State<_AnimatedOpacityDemo> createState() => _AnimatedOpacityDemoState();
}

class _AnimatedOpacityDemoState extends State<_AnimatedOpacityDemo> {
  double _opacity = 1.0;
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      AnimatedOpacity(
        opacity: _opacity,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
        child: Container(
          width: 140,
          height: 140,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF009688), Color(0xFF4CAF50)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Center(
            child: Icon(Icons.star_rounded, color: Colors.white, size: 60),
          ),
        ),
      ),
      const SizedBox(height: 16),
      ElevatedButton.icon(
        onPressed: () => setState(() {
          _opacity = _opacity == 1.0 ? 0.0 : 1.0;
        }),
        icon: Icon(_opacity == 1.0 ? Icons.visibility_off : Icons.visibility),
        label: Text(_opacity == 1.0 ? 'Ocultar' : 'Mostrar'),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF1A1A2E),
          foregroundColor: Colors.white70,
        ),
      ),
    ]);
  }
}

class _AnimatedAlignDemo extends StatefulWidget {
  const _AnimatedAlignDemo();
  @override
  State<_AnimatedAlignDemo> createState() => _AnimatedAlignDemoState();
}

class _AnimatedAlignDemoState extends State<_AnimatedAlignDemo> {
  int _index = 0;
  final List<Alignment> _positions = [
    Alignment.topLeft,
    Alignment.topRight,
    Alignment.bottomRight,
    Alignment.bottomLeft,
    Alignment.center,
  ];

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(
        height: 200,
        width: 200,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white12),
        ),
        child: AnimatedAlign(
          alignment: _positions[_index],
          duration: const Duration(milliseconds: 600),
          curve: Curves.bounceOut,
          child: Container(
            width: 50,
            height: 50,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFF9800), Color(0xFFFF5722)],
              ),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.circle, color: Colors.white, size: 20),
          ),
        ),
      ),
      const SizedBox(height: 16),
      ElevatedButton.icon(
        onPressed: () =>
            setState(() => _index = (_index + 1) % _positions.length),
        icon: const Icon(Icons.shuffle_rounded),
        label: const Text('Mover'),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF1A1A2E),
          foregroundColor: Colors.white70,
        ),
      ),
    ]);
  }
}

class _TweenBuilderDemo extends StatefulWidget {
  const _TweenBuilderDemo();
  @override
  State<_TweenBuilderDemo> createState() => _TweenBuilderDemoState();
}

class _TweenBuilderDemoState extends State<_TweenBuilderDemo> {
  double _angle = 0;
  Color _color = Colors.blue;
  int _colorIndex = 0;
  final List<Color> _colors = [
    Colors.blue, Colors.purple, Colors.red, Colors.orange, Colors.green
  ];

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      TweenAnimationBuilder<double>(
        tween: Tween(begin: 0.0, end: _angle),
        duration: const Duration(milliseconds: 700),
        curve: Curves.elasticOut,
        builder: (_, value, child) =>
            Transform.rotate(angle: value, child: child),
        child: TweenAnimationBuilder<Color?>(
          tween: ColorTween(begin: Colors.blue, end: _color),
          duration: const Duration(milliseconds: 500),
          builder: (_, color, __) => Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(color: (color ?? Colors.blue).withOpacity(0.4),
                    blurRadius: 20)
              ],
            ),
            child: const Icon(Icons.star, color: Colors.white, size: 48),
          ),
        ),
      ),
      const SizedBox(height: 20),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        ElevatedButton.icon(
          onPressed: () => setState(() => _angle += math.pi / 2),
          icon: const Icon(Icons.rotate_right),
          label: const Text('Rotar'),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1A1A2E),
            foregroundColor: Colors.white70,
          ),
        ),
        const SizedBox(width: 8),
        ElevatedButton.icon(
          onPressed: () {
            setState(() {
              _colorIndex = (_colorIndex + 1) % _colors.length;
              _color = _colors[_colorIndex];
            });
          },
          icon: const Icon(Icons.color_lens),
          label: const Text('Color'),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1A1A2E),
            foregroundColor: Colors.white70,
          ),
        ),
      ]),
    ]);
  }
}

// ─── INTERMEDIO ──────────────────────────────────────────────────────────────

class _ControllerDemo extends StatefulWidget {
  const _ControllerDemo();
  @override
  State<_ControllerDemo> createState() => _ControllerDemoState();
}

class _ControllerDemoState extends State<_ControllerDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  bool _running = true;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 3))
      ..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      AnimatedBuilder(
        animation: _ctrl,
        builder: (_, child) => Stack(
          alignment: Alignment.center,
          children: [
            Transform.rotate(
              angle: _ctrl.value * 2 * math.pi,
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF6C63FF).withOpacity(0.3),
                    width: 2,
                  ),
                ),
              ),
            ),
            Transform.rotate(
              angle: -_ctrl.value * 4 * math.pi,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFFE91E63).withOpacity(0.5),
                    width: 2,
                  ),
                ),
              ),
            ),
            Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF6C63FF), Color(0xFFE91E63)],
                ),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.settings, color: Colors.white, size: 22),
            ),
          ],
        ),
      ),
      const SizedBox(height: 16),
      AnimatedBuilder(
        animation: _ctrl,
        builder: (_, __) => Text(
          'Progreso: ${(_ctrl.value * 100).toStringAsFixed(0)}%',
          style: const TextStyle(color: Colors.white38, fontSize: 12),
        ),
      ),
      const SizedBox(height: 8),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        IconButton(
          onPressed: () {
            setState(() {
              if (_running) {
                _ctrl.stop();
              } else {
                _ctrl.repeat();
              }
              _running = !_running;
            });
          },
          icon: Icon(_running ? Icons.pause_circle : Icons.play_circle,
              color: const Color(0xFF6C63FF), size: 36),
        ),
        IconButton(
          onPressed: () {
            _ctrl.reset();
            _ctrl.repeat();
            setState(() => _running = true);
          },
          icon: const Icon(Icons.replay_circle_filled,
              color: Colors.white38, size: 36),
        ),
      ]),
    ]);
  }
}

class _TweenCurveDemo extends StatefulWidget {
  const _TweenCurveDemo();
  @override
  State<_TweenCurveDemo> createState() => _TweenCurveDemoState();
}

class _TweenCurveDemoState extends State<_TweenCurveDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _size;
  late Animation<Color?> _color;
  int _curveIndex = 0;
  final List<MapEntry<String, Curve>> _curves = [
    MapEntry('easeInOut', Curves.easeInOut),
    MapEntry('bounceOut', Curves.bounceOut),
    MapEntry('elasticOut', Curves.elasticOut),
    MapEntry('easeInBack', Curves.easeInBack),
    MapEntry('linear', Curves.linear),
  ];

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000));
    _updateAnimation();
  }

  void _updateAnimation() {
    final curve = _curves[_curveIndex].value;
    final curved = CurvedAnimation(parent: _ctrl, curve: curve);
    _size = Tween<double>(begin: 60, end: 160).animate(curved);
    _color = ColorTween(
      begin: const Color(0xFF2196F3),
      end: const Color(0xFFE91E63),
    ).animate(curved);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(
        height: 180,
        alignment: Alignment.center,
        child: AnimatedBuilder(
          animation: _ctrl,
          builder: (_, __) => Container(
            width: _size.value,
            height: _size.value,
            decoration: BoxDecoration(
              color: _color.value,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: (_color.value ?? Colors.blue).withOpacity(0.4),
                  blurRadius: 20,
                ),
              ],
            ),
          ),
        ),
      ),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          'Curva: ${_curves[_curveIndex].key}',
          style: const TextStyle(
            color: Color(0xFF6C63FF),
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      const SizedBox(height: 12),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        ElevatedButton(
          onPressed: () {
            _ctrl.reset();
            _ctrl.forward();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6C63FF),
            foregroundColor: Colors.white,
          ),
          child: const Text('▶ Animar'),
        ),
        const SizedBox(width: 8),
        ElevatedButton(
          onPressed: () {
            setState(() {
              _curveIndex = (_curveIndex + 1) % _curves.length;
              _updateAnimation();
            });
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1A1A2E),
            foregroundColor: Colors.white70,
          ),
          child: const Text('Cambiar curva'),
        ),
      ]),
    ]);
  }
}

class _TransitionWidgetsDemo extends StatefulWidget {
  const _TransitionWidgetsDemo();
  @override
  State<_TransitionWidgetsDemo> createState() => _TransitionWidgetsDemoState();
}

class _TransitionWidgetsDemoState extends State<_TransitionWidgetsDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<Offset> _slide;
  late Animation<double> _fade;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _slide = Tween<Offset>(
      begin: const Offset(-1, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    _fade = Tween<double>(begin: 0, end: 1).animate(_ctrl);
    _scale = Tween<double>(begin: 0.5, end: 1.0)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      FadeTransition(
        opacity: _fade,
        child: SlideTransition(
          position: _slide,
          child: ScaleTransition(
            scale: _scale,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1E3A5F), Color(0xFF2E1A4F)],
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white12),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.notifications_active, color: Colors.orange),
                  SizedBox(width: 8),
                  Text('Notificación animada!',
                      style: TextStyle(color: Colors.white, fontSize: 13)),
                ],
              ),
            ),
          ),
        ),
      ),
      const SizedBox(height: 20),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        ElevatedButton.icon(
          onPressed: () => _ctrl.forward(from: 0),
          icon: const Icon(Icons.play_arrow),
          label: const Text('Slide + Fade + Scale'),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2196F3),
            foregroundColor: Colors.white,
          ),
        ),
      ]),
    ]);
  }
}

class _HeroDemo extends StatelessWidget {
  const _HeroDemo();

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      const Text(
        'Toca la imagen para ver el Hero',
        style: TextStyle(color: Colors.white54, fontSize: 13),
      ),
      const SizedBox(height: 16),
      GestureDetector(
        onTap: () => Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (_, anim, __) => _HeroDetailPage(),
            transitionDuration: const Duration(milliseconds: 500),
            transitionsBuilder: (_, anim, __, child) =>
                FadeTransition(opacity: anim, child: child),
          ),
        ),
        child: Hero(
          tag: 'hero-demo-icon',
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF6C63FF), Color(0xFFE91E63)],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF6C63FF).withOpacity(0.4),
                  blurRadius: 20,
                ),
              ],
            ),
            child: const Icon(Icons.rocket_launch, color: Colors.white, size: 40),
          ),
        ),
      ),
      const SizedBox(height: 8),
      const Text('↑ Toca', style: TextStyle(color: Colors.white38, fontSize: 11)),
    ]);
  }
}

class _HeroDetailPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        title: const Text('Pantalla destino'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Hero(
              tag: 'hero-demo-icon',
              child: Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF6C63FF), Color(0xFFE91E63)],
                  ),
                  borderRadius: BorderRadius.circular(40),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6C63FF).withOpacity(0.5),
                      blurRadius: 40,
                    ),
                  ],
                ),
                child: const Icon(Icons.rocket_launch,
                    color: Colors.white, size: 100),
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              '¡El Hero voló hasta aquí!',
              style: TextStyle(color: Colors.white, fontSize: 18,
                  fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            const Text(
              'Flutter animó el elemento entre pantallas',
              style: TextStyle(color: Colors.white54, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── AVANZADO ─────────────────────────────────────────────────────────────────

class _StaggeredDemo extends StatefulWidget {
  const _StaggeredDemo();
  @override
  State<_StaggeredDemo> createState() => _StaggeredDemoState();
}

class _StaggeredDemoState extends State<_StaggeredDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late List<Animation<double>> _opacities;
  late List<Animation<Offset>> _slides;

  final List<Map<String, dynamic>> _items = [
    {'icon': Icons.design_services, 'text': 'Diseño UI', 'color': Color(0xFF6C63FF)},
    {'icon': Icons.code, 'text': 'Desarrollo', 'color': Color(0xFF2196F3)},
    {'icon': Icons.animation, 'text': 'Animaciones', 'color': Color(0xFFE91E63)},
    {'icon': Icons.rocket_launch, 'text': 'Deploy', 'color': Color(0xFF4CAF50)},
  ];

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1600));

    _opacities = List.generate(4, (i) {
      final start = i * 0.18;
      final end = (start + 0.4).clamp(0.0, 1.0);
      return Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
          parent: _ctrl,
          curve: Interval(start, end, curve: Curves.easeOut),
        ),
      );
    });

    _slides = List.generate(4, (i) {
      final start = i * 0.18;
      final end = (start + 0.45).clamp(0.0, 1.0);
      return Tween<Offset>(
        begin: const Offset(0.4, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: _ctrl,
        curve: Interval(start, end, curve: Curves.easeOut),
      ));
    });

    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      AnimatedBuilder(
        animation: _ctrl,
        builder: (_, __) => Column(
          children: List.generate(_items.length, (i) {
            final item = _items[i];
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: FadeTransition(
                opacity: _opacities[i],
                child: SlideTransition(
                  position: _slides[i],
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.04),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: (item['color'] as Color).withOpacity(0.2)),
                    ),
                    child: Row(children: [
                      Icon(item['icon'] as IconData,
                          color: item['color'] as Color, size: 20),
                      const SizedBox(width: 10),
                      Text(item['text'] as String,
                          style: const TextStyle(color: Colors.white70,
                              fontSize: 13, fontWeight: FontWeight.w500)),
                    ]),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
      const SizedBox(height: 12),
      TextButton.icon(
        onPressed: () {
          _ctrl.reset();
          _ctrl.forward();
        },
        icon: const Icon(Icons.replay, size: 16),
        label: const Text('Repetir secuencia'),
        style: TextButton.styleFrom(foregroundColor: Colors.white38),
      ),
    ]);
  }
}

class _CustomPainterDemo extends StatefulWidget {
  const _CustomPainterDemo();
  @override
  State<_CustomPainterDemo> createState() => _CustomPainterDemoState();
}

class _CustomPainterDemoState extends State<_CustomPainterDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 3))
      ..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      AnimatedBuilder(
        animation: _ctrl,
        builder: (_, __) => CustomPaint(
          painter: _WavePainter(progress: _ctrl.value),
          size: const Size(280, 140),
        ),
      ),
      const SizedBox(height: 8),
      const Text('CustomPainter dibuja en el canvas de la GPU',
          style: TextStyle(color: Colors.white38, fontSize: 11)),
    ]);
  }
}

class _WavePainter extends CustomPainter {
  final double progress;
  _WavePainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint1 = Paint()
      ..color = const Color(0xFF6C63FF).withOpacity(0.6)
      ..style = PaintingStyle.fill;

    final paint2 = Paint()
      ..color = const Color(0xFFE91E63).withOpacity(0.4)
      ..style = PaintingStyle.fill;

    _drawWave(canvas, size, paint1, progress, 25, 0.6);
    _drawWave(canvas, size, paint2, progress + 0.3, 18, 0.55);
  }

  void _drawWave(Canvas canvas, Size size, Paint paint,
      double offset, double amplitude, double heightFactor) {
    final path = Path();
    path.moveTo(0, size.height * heightFactor);
    for (double x = 0; x <= size.width; x++) {
      final y = size.height * heightFactor +
          amplitude * math.sin((x / size.width * 2 * math.pi) +
              (offset * 2 * math.pi));
      path.lineTo(x, y);
    }
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_WavePainter old) => old.progress != progress;
}

class _RouteTransitionDemo extends StatelessWidget {
  const _RouteTransitionDemo();

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      const Text(
        'Toca cada botón para ver\ntransiciones personalizadas',
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.white54, fontSize: 13),
      ),
      const SizedBox(height: 20),
      ..._buildTransitionButtons(context),
    ]);
  }

  List<Widget> _buildTransitionButtons(BuildContext context) {
    final transitions = [
      ('Slide + Scale', const Color(0xFF6C63FF)),
      ('Fade + Zoom', const Color(0xFFE91E63)),
      ('Flip Horizontal', const Color(0xFF00BCD4)),
    ];

    return transitions.asMap().entries.map((e) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => Navigator.push(
              context,
              _buildTransition(e.key, e.value.$1),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: e.value.$2.withOpacity(0.15),
              foregroundColor: e.value.$2,
              side: BorderSide(color: e.value.$2.withOpacity(0.3)),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            child: Text(e.value.$1),
          ),
        ),
      );
    }).toList();
  }

  PageRoute _buildTransition(int type, String name) {
    return PageRouteBuilder(
      pageBuilder: (_, __, ___) => _TransitionPreviewPage(name: name),
      transitionDuration: const Duration(milliseconds: 600),
      transitionsBuilder: (_, anim, secAnim, child) {
        final curved = CurvedAnimation(parent: anim, curve: Curves.easeOutCubic);
        switch (type) {
          case 0:
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.1),
                end: Offset.zero,
              ).animate(curved),
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.85, end: 1.0).animate(curved),
                child: FadeTransition(opacity: curved, child: child),
              ),
            );
          case 1:
            return ScaleTransition(
              scale: Tween<double>(begin: 0.6, end: 1.0).animate(curved),
              child: FadeTransition(opacity: curved, child: child),
            );
          case 2:
          default:
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(1.0, 0),
                end: Offset.zero,
              ).animate(curved),
              child: child,
            );
        }
      },
    );
  }
}

class _TransitionPreviewPage extends StatelessWidget {
  final String name;
  const _TransitionPreviewPage({required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        title: Text(name),
      ),
      body: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Icon(Icons.check_circle_outline,
              color: Color(0xFF4CAF50), size: 80),
          const SizedBox(height: 16),
          Text('Transición: $name',
              style: const TextStyle(color: Colors.white,
                  fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          const Text('PageRouteBuilder en acción',
              style: TextStyle(color: Colors.white54, fontSize: 13)),
        ]),
      ),
    );
  }
}

class _PhysicsDemo extends StatefulWidget {
  const _PhysicsDemo();
  @override
  State<_PhysicsDemo> createState() => _PhysicsDemoState();
}

class _PhysicsDemoState extends State<_PhysicsDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  double _offset = 0.0;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      lowerBound: -150.0,
      upperBound: 150.0,
      value: 0.0,
    )..addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _onDragEnd(DragEndDetails details) {
    const spring = SpringDescription(
      mass: 1.0,
      stiffness: 180.0,
      damping: 22.0,
    );
    final sim = SpringSimulation(
      spring,
      _ctrl.value,
      0.0,
      details.velocity.pixelsPerSecond.dy * 0.2,
    );
    _ctrl.animateWith(sim);
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      const Text('Arrastra la bola',
          style: TextStyle(color: Colors.white54, fontSize: 13)),
      const SizedBox(height: 8),
      SizedBox(
        height: 200,
        child: Center(
          child: GestureDetector(
            onVerticalDragUpdate: (d) {
              _ctrl.value =
                  (_ctrl.value + d.delta.dy).clamp(-150.0, 150.0);
            },
            onVerticalDragEnd: _onDragEnd,
            child: Transform.translate(
              offset: Offset(0, _ctrl.value),
              child: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  gradient: const RadialGradient(
                    center: Alignment(-0.3, -0.3),
                    colors: [Color(0xFFAA97FF), Color(0xFF6C63FF)],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6C63FF).withOpacity(0.5),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Icon(Icons.fiber_manual_record,
                    color: Colors.white24, size: 20),
              ),
            ),
          ),
        ),
      ),
      Text(
        'Offset: ${_ctrl.value.toStringAsFixed(1)}px',
        style: const TextStyle(color: Colors.white38, fontSize: 11),
      ),
    ]);
  }
}

// ─── EXPERTO ─────────────────────────────────────────────────────────────────

class _RiveDemo extends StatefulWidget {
  const _RiveDemo();
  @override
  State<_RiveDemo> createState() => _RiveDemoState();
}

class _RiveDemoState extends State<_RiveDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(seconds: 3))
      ..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      AnimatedBuilder(
        animation: _ctrl,
        builder: (_, __) => CustomPaint(
          painter: _RiveMockPainter(progress: _ctrl.value),
          size: const Size(200, 200),
        ),
      ),
      const SizedBox(height: 12),
      Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.orange.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.orange.withOpacity(0.3)),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.info_outline, color: Colors.orange, size: 16),
            SizedBox(width: 6),
            Text(
              'Requiere paquete rive + archivo .riv',
              style: TextStyle(color: Colors.orange, fontSize: 11),
            ),
          ],
        ),
      ),
    ]);
  }
}

class _RiveMockPainter extends CustomPainter {
  final double progress;
  _RiveMockPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    // Draw animated rings mimicking Rive-style animation
    for (int i = 0; i < 5; i++) {
      final phase = (progress + i * 0.2) % 1.0;
      final radius = 20.0 + i * 16.0 + math.sin(phase * 2 * math.pi) * 5;
      final opacity = (1.0 - i * 0.18).clamp(0.0, 1.0);

      final paint = Paint()
        ..color = Color.lerp(
              const Color(0xFF6C63FF),
              const Color(0xFFE91E63),
              i / 4,
            )!
            .withOpacity(opacity * 0.6)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5;

      canvas.drawCircle(center, radius, paint);
    }

    // Central icon
    final iconPaint = Paint()
      ..color = const Color(0xFF6C63FF).withOpacity(0.9)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, 20, iconPaint);

    final angle = progress * 2 * math.pi;
    final dotOffset = Offset(
      center.dx + 14 * math.cos(angle),
      center.dy + 14 * math.sin(angle),
    );
    canvas.drawCircle(dotOffset, 4,
        Paint()..color = Colors.white.withOpacity(0.9));
  }

  @override
  bool shouldRepaint(_RiveMockPainter old) => old.progress != progress;
}

class _FlutterAnimateDemo extends StatefulWidget {
  const _FlutterAnimateDemo();
  @override
  State<_FlutterAnimateDemo> createState() => _FlutterAnimateDemoState();
}

class _FlutterAnimateDemoState extends State<_FlutterAnimateDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  bool _triggered = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1500));
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      ..._buildChainedItems(),
      const SizedBox(height: 16),
      ElevatedButton.icon(
        onPressed: () {
          setState(() => _triggered = !_triggered);
          _ctrl.reset();
          _ctrl.forward();
        },
        icon: const Icon(Icons.auto_awesome, size: 16),
        label: const Text('Replay .animate() chain'),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF1A1A2E),
          foregroundColor: const Color(0xFF6C63FF),
          side: const BorderSide(color: Color(0xFF6C63FF), width: 1),
        ),
      ),
    ]);
  }

  List<Widget> _buildChainedItems() {
    final items = [
      ('fadeIn + slideY', const Color(0xFF6C63FF)),
      ('scale + shimmer', const Color(0xFF2196F3)),
      ('slide + rotate', const Color(0xFFE91E63)),
    ];

    return items.asMap().entries.map((e) {
      final delay = e.key * 300;
      return _DelayedEntry(
        controller: _ctrl,
        delay: delay / 1500,
        color: e.value.$2,
        label: e.value.$1,
      );
    }).toList();
  }
}

class _DelayedEntry extends StatelessWidget {
  final AnimationController controller;
  final double delay;
  final Color color;
  final String label;

  const _DelayedEntry({
    required this.controller,
    required this.delay,
    required this.color,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final start = delay;
    final end = (delay + 0.5).clamp(0.0, 1.0);
    final anim = CurvedAnimation(
      parent: controller,
      curve: Interval(start, end, curve: Curves.easeOut),
    );
    final fade = Tween<double>(begin: 0, end: 1).animate(anim);
    final slide = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(anim);

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: FadeTransition(
        opacity: fade,
        child: SlideTransition(
          position: slide,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: color.withOpacity(0.3)),
            ),
            child: Row(children: [
              Icon(Icons.auto_awesome, color: color, size: 16),
              const SizedBox(width: 8),
              Text(label,
                  style: TextStyle(color: color,
                      fontSize: 12, fontWeight: FontWeight.w600)),
            ]),
          ),
        ),
      ),
    );
  }
}

class _ShaderDemo extends StatefulWidget {
  const _ShaderDemo();
  @override
  State<_ShaderDemo> createState() => _ShaderDemoState();
}

class _ShaderDemoState extends State<_ShaderDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 4))
      ..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: AnimatedBuilder(
          animation: _ctrl,
          builder: (_, __) => CustomPaint(
            painter: _PlasmaShaderMock(progress: _ctrl.value),
            size: const Size(280, 160),
          ),
        ),
      ),
      const SizedBox(height: 12),
      Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF6C63FF).withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFF6C63FF).withOpacity(0.3)),
        ),
        child: const Text(
          'Simulación GLSL — En producción usa FragmentShader\ncon archivos .frag ejecutándose en la GPU',
          textAlign: TextAlign.center,
          style: TextStyle(color: Color(0xFF6C63FF), fontSize: 11),
        ),
      ),
    ]);
  }
}

class _PlasmaShaderMock extends CustomPainter {
  final double progress;
  _PlasmaShaderMock({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final t = progress * 2 * math.pi;
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);

    for (double x = 0; x < size.width; x += 4) {
      for (double y = 0; y < size.height; y += 4) {
        final nx = x / size.width;
        final ny = y / size.height;

        final r = (math.sin(nx * 6 + t) * 0.5 + 0.5);
        final g = (math.sin(ny * 5 + t * 1.3) * 0.5 + 0.5);
        final b = (math.sin((nx + ny) * 4 + t * 0.7) * 0.5 + 0.5);

        final paint = Paint()
          ..color = Color.fromRGBO(
            (r * 180 + 30).round().clamp(0, 255),
            (g * 100 + 20).round().clamp(0, 255),
            (b * 220 + 30).round().clamp(0, 255),
            0.85,
          );
        canvas.drawRect(Rect.fromLTWH(x, y, 4, 4), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_PlasmaShaderMock old) => old.progress != progress;
}

class _MagneticDemo extends StatefulWidget {
  const _MagneticDemo();
  @override
  State<_MagneticDemo> createState() => _MagneticDemoState();
}

class _MagneticDemoState extends State<_MagneticDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  Offset _position = Offset.zero;
  Offset _targetPosition = Offset.zero;
  Offset _lastPan = Offset.zero;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(seconds: 1))
      ..repeat()
      ..addListener(_update);
  }

  void _update() {
    setState(() {
      _position = Offset.lerp(_position, _targetPosition, 0.12)!;
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      const Text('Arrastra el dedo sobre el área',
          style: TextStyle(color: Colors.white54, fontSize: 13)),
      const SizedBox(height: 12),
      GestureDetector(
        onPanUpdate: (d) {
          final delta = d.localPosition - const Offset(140, 80);
          _targetPosition = delta * 0.3;
          if (_targetPosition.distance > 50) {
            _targetPosition = _targetPosition / _targetPosition.distance * 50;
          }
        },
        onPanEnd: (_) => _targetPosition = Offset.zero,
        child: Container(
          width: 280,
          height: 160,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.03),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white10),
          ),
          child: Center(
            child: Transform.translate(
              offset: _position,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFE91E63), Color(0xFF9C27B0)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFE91E63).withOpacity(0.4),
                      blurRadius: 20,
                      offset: _position * 0.5,
                    ),
                  ],
                ),
                child: const Icon(Icons.favorite, color: Colors.white, size: 36),
              ),
            ),
          ),
        ),
      ),
      const SizedBox(height: 8),
      Text(
        'Offset: (${_position.dx.toStringAsFixed(1)}, ${_position.dy.toStringAsFixed(1)})',
        style: const TextStyle(color: Colors.white38, fontSize: 11),
      ),
    ]);
  }
}
