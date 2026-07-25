import '../models/lesson.dart';

const List<Lesson> allLessons = [
  // ─── BÁSICO ───────────────────────────────────────────────────────────────
  Lesson(
    id: 'b1',
    level: Level.basic,
    title: 'AnimatedContainer',
    description: 'Anima propiedades como tamaño, color y borde automáticamente.',
    concept: 'Implicit Animation',
    explanation:
        'AnimatedContainer es la forma más sencilla de comenzar con animaciones en Flutter. '
        'Detecta cambios en sus propiedades y realiza la transición de forma automática usando '
        'una curva y duración que tú defines. No necesitas controladores ni StatefulWidget complejo.',
    keyPoints: [
      'No requiere AnimationController',
      'Detecta cambios y anima solo',
      'Acepta Duration y Curve',
      'Ideal para: tamaño, color, padding, bordes',
    ],
    codeSnippet: '''
class AnimatedBoxDemo extends StatefulWidget {
  @override
  State<AnimatedBoxDemo> createState() => _State();
}

class _State extends State<AnimatedBoxDemo> {
  bool _big = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _big = !_big),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 600),
        curve: Curves.easeInOut,
        width: _big ? 200 : 80,
        height: _big ? 200 : 80,
        decoration: BoxDecoration(
          color: _big ? Colors.purple : Colors.blue,
          borderRadius: BorderRadius.circular(_big ? 100 : 8),
        ),
      ),
    );
  }
}''',
  ),

  Lesson(
    id: 'b2',
    level: Level.basic,
    title: 'AnimatedOpacity',
    description: 'Hace que un widget aparezca o desaparezca con un fade suave.',
    concept: 'Implicit Animation',
    explanation:
        'AnimatedOpacity controla la transparencia de un widget con una transición suave. '
        'Es perfecto para efectos de aparecer/desaparecer (fade in / fade out). '
        'Solo cambia el valor de opacity y Flutter hace el resto.',
    keyPoints: [
      'Opacity va de 0.0 (invisible) a 1.0 (visible)',
      'Muy útil para mostrar/ocultar elementos',
      'Combina bien con Visibility',
      'El widget sigue ocupando espacio aunque sea invisible',
    ],
    codeSnippet: '''
class FadeDemo extends StatefulWidget {
  @override
  State<FadeDemo> createState() => _State();
}

class _State extends State<FadeDemo> {
  double _opacity = 1.0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedOpacity(
          opacity: _opacity,
          duration: Duration(seconds: 1),
          curve: Curves.easeIn,
          child: Container(
            width: 150,
            height: 150,
            color: Colors.teal,
            child: Icon(Icons.star, size: 80, color: Colors.white),
          ),
        ),
        ElevatedButton(
          onPressed: () => setState(() {
            _opacity = _opacity == 1.0 ? 0.0 : 1.0;
          }),
          child: Text('Toggle Fade'),
        ),
      ],
    );
  }
}''',
  ),

  Lesson(
    id: 'b3',
    level: Level.basic,
    title: 'AnimatedAlign',
    description: 'Mueve un widget suavemente dentro de su contenedor.',
    concept: 'Implicit Animation',
    explanation:
        'AnimatedAlign anima la posición de un widget usando valores de alineación (-1.0 a 1.0). '
        'Es ideal para mover elementos dentro de un contenedor sin calcular posiciones exactas. '
        'Junto con AnimatedPadding y AnimatedPositioned forman las herramientas de posicionamiento animado.',
    keyPoints: [
      'Usa Alignment(-1, -1) = arriba-izquierda',
      'Alignment(1, 1) = abajo-derecha',
      'Alignment(0, 0) = centro',
      'Perfecto para animaciones de entrada/salida',
    ],
    codeSnippet: '''
class AlignDemo extends StatefulWidget {
  @override
  State<AlignDemo> createState() => _State();
}

class _State extends State<AlignDemo> {
  Alignment _align = Alignment.topLeft;

  final List<Alignment> _positions = [
    Alignment.topLeft,
    Alignment.topRight,
    Alignment.bottomRight,
    Alignment.bottomLeft,
  ];
  int _index = 0;

  void _move() {
    setState(() {
      _index = (_index + 1) % _positions.length;
      _align = _positions[_index];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(
        height: 250, width: 250,
        color: Colors.black12,
        child: AnimatedAlign(
          alignment: _align,
          duration: Duration(milliseconds: 700),
          curve: Curves.bounceOut,
          child: Container(
            width: 60, height: 60,
            decoration: BoxDecoration(
              color: Colors.orange,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
      ElevatedButton(onPressed: _move, child: Text('Mover')),
    ]);
  }
}''',
  ),

  Lesson(
    id: 'b4',
    level: Level.basic,
    title: 'TweenAnimationBuilder',
    description: 'Anima cualquier valor numérico o de color sin controlador.',
    concept: 'Implicit Animation',
    explanation:
        'TweenAnimationBuilder es la animación implícita más flexible. Puedes animar '
        'cualquier tipo que tenga un Tween: double, Color, Offset, etc. '
        'El builder recibe el valor actual y construye el widget en cada frame.',
    keyPoints: [
      'Funciona con cualquier tipo compatible con Tween',
      'No necesitas AnimationController',
      'Se ejecuta automáticamente al cambiar el target',
      'Usa onEnd para encadenar animaciones',
    ],
    codeSnippet: '''
TweenAnimationBuilder<double>(
  tween: Tween(begin: 0.0, end: _angle),
  duration: Duration(milliseconds: 800),
  curve: Curves.elasticOut,
  builder: (context, value, child) {
    return Transform.rotate(
      angle: value,
      child: child,
    );
  },
  child: Icon(Icons.refresh, size: 80),
)

// Para animar color:
TweenAnimationBuilder<Color?>(
  tween: ColorTween(
    begin: Colors.blue,
    end: _isActive ? Colors.red : Colors.blue,
  ),
  duration: Duration(milliseconds: 500),
  builder: (context, color, _) {
    return Container(
      color: color,
      width: 100, height: 100,
    );
  },
)''',
  ),

  // ─── INTERMEDIO ───────────────────────────────────────────────────────────
  Lesson(
    id: 'i1',
    level: Level.intermediate,
    title: 'AnimationController',
    description: 'El motor de las animaciones explícitas en Flutter.',
    concept: 'Explicit Animation',
    explanation:
        'AnimationController es el núcleo de las animaciones explícitas. Controla el tiempo '
        'de la animación de 0.0 a 1.0. Necesita un TickerProvider (vsync) para funcionar '
        'eficientemente ligado al refresco de pantalla. Debes hacer dispose() para evitar memory leaks.',
    keyPoints: [
      'Requiere SingleTickerProviderStateMixin',
      'Siempre llama dispose() en el State',
      'Métodos: forward(), reverse(), repeat(), stop()',
      'Valor va de lowerBound a upperBound (por defecto 0.0 - 1.0)',
    ],
    codeSnippet: '''
class SpinDemo extends StatefulWidget {
  @override
  State<SpinDemo> createState() => _State();
}

class _State extends State<SpinDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    )..repeat(); // gira infinito
  }

  @override
  void dispose() {
    _ctrl.dispose(); // ¡OBLIGATORIO!
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, child) => Transform.rotate(
        angle: _ctrl.value * 2 * 3.14159,
        child: child,
      ),
      child: Icon(Icons.settings, size: 80),
    );
  }
}''',
  ),

  Lesson(
    id: 'i2',
    level: Level.intermediate,
    title: 'Tween & CurvedAnimation',
    description: 'Mapea valores del controlador a rangos personalizados con curvas.',
    concept: 'Explicit Animation',
    explanation:
        'Un Tween transforma el rango 0.0-1.0 del controlador a cualquier rango que necesites. '
        'CurvedAnimation aplica una curva matemática al progreso lineal, haciendo que la animación '
        'acelere, desacelere, rebote, etc. La combinación de ambos es muy poderosa.',
    keyPoints: [
      'Tween.animate(controller) retorna una Animation<T>',
      'CurvedAnimation envuelve al controller con una curva',
      'Puedes encadenar: Tween.animate(CurvedAnimation(...))',
      'Curves tiene +40 curvas predefinidas',
    ],
    codeSnippet: '''
late AnimationController _ctrl;
late Animation<double> _size;
late Animation<Color?> _color;

@override
void initState() {
  super.initState();
  _ctrl = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: 1200),
  );

  // CurvedAnimation para suavizar
  final curved = CurvedAnimation(
    parent: _ctrl,
    curve: Curves.elasticOut,
  );

  // Tween para el tamaño: 50 → 200
  _size = Tween<double>(
    begin: 50.0,
    end: 200.0,
  ).animate(curved);

  // Tween para el color
  _color = ColorTween(
    begin: Colors.blue,
    end: Colors.purple,
  ).animate(_ctrl); // curva diferente
}

// En build:
AnimatedBuilder(
  animation: _ctrl,
  builder: (_, __) => Container(
    width: _size.value,
    height: _size.value,
    color: _color.value,
  ),
)''',
  ),

  Lesson(
    id: 'i3',
    level: Level.intermediate,
    title: 'SlideTransition & FadeTransition',
    description: 'Widgets de transición que usan Animation<T> directamente.',
    concept: 'Transition Widgets',
    explanation:
        'Flutter incluye widgets de transición listos para usar: SlideTransition, FadeTransition, '
        'ScaleTransition, RotationTransition. Estos aceptan una Animation y la aplican a sus '
        'hijos sin necesidad de AnimatedBuilder, siendo más eficientes porque no reconstruyen el árbol completo.',
    keyPoints: [
      'Más eficientes que AnimatedBuilder para efectos comunes',
      'SlideTransition usa Offset (proporcional al tamaño)',
      'FadeTransition acepta Animation<double>',
      'Se pueden combinar con Stack para solapamientos',
    ],
    codeSnippet: '''
late AnimationController _ctrl;
late Animation<Offset> _slide;
late Animation<double> _fade;

@override
void initState() {
  super.initState();
  _ctrl = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: 800),
  );

  _slide = Tween<Offset>(
    begin: Offset(-1.0, 0.0), // desde la izquierda
    end: Offset.zero,
  ).animate(CurvedAnimation(
    parent: _ctrl,
    curve: Curves.easeOut,
  ));

  _fade = Tween<double>(
    begin: 0.0,
    end: 1.0,
  ).animate(_ctrl);
}

// En build - combinar slide + fade:
FadeTransition(
  opacity: _fade,
  child: SlideTransition(
    position: _slide,
    child: Card(
      child: ListTile(title: Text('Animado!')),
    ),
  ),
)''',
  ),

  Lesson(
    id: 'i4',
    level: Level.intermediate,
    title: 'Hero Animation',
    description: 'Transición compartida entre pantallas de forma automática.',
    concept: 'Hero Transitions',
    explanation:
        'Hero es una de las animaciones más impresionantes y fáciles de implementar. '
        'Cuando navegas entre dos pantallas que tienen widgets Hero con el mismo tag, '
        'Flutter anima automáticamente la transición del elemento compartido, creando '
        'una continuidad visual elegante.',
    keyPoints: [
      'El tag debe ser único e igual en ambas pantallas',
      'El tag puede ser cualquier Object (String, int, etc.)',
      'Funciona con Navigator.push automáticamente',
      'Personalizable con createRectTween y flightShuttleBuilder',
    ],
    codeSnippet: '''
// Pantalla 1: Lista
Hero(
  tag: 'product-image-\$productId',
  child: Image.network(imageUrl, width: 80, height: 80),
)

// Al navegar:
Navigator.push(context, MaterialPageRoute(
  builder: (_) => DetailScreen(productId: productId),
));

// Pantalla 2: Detalle
Hero(
  tag: 'product-image-\$productId',
  child: Image.network(imageUrl,
    width: double.infinity,
    height: 300,
    fit: BoxFit.cover,
  ),
)

// El Flutter hace el vuelo automáticamente!
// Para personalizar la curva de vuelo:
MaterialApp(
  theme: ThemeData(
    pageTransitionsTheme: PageTransitionsTheme(
      builders: {
        TargetPlatform.android: ZoomPageTransitionsBuilder(),
      },
    ),
  ),
)''',
  ),

  // ─── AVANZADO ─────────────────────────────────────────────────────────────
  Lesson(
    id: 'a1',
    level: Level.advanced,
    title: 'Staggered Animations',
    description: 'Coordina múltiples animaciones con retrasos en secuencia.',
    concept: 'Staggered',
    explanation:
        'Las animaciones escalonadas (staggered) crean un efecto visual donde múltiples '
        'elementos aparecen en secuencia. Se logra usando un solo AnimationController '
        'con Intervals: porciones del 0.0-1.0 que activan diferentes animaciones. '
        'El resultado es profesional y muy fluido.',
    keyPoints: [
      'Un solo controller, múltiples Intervals',
      'Interval(begin, end, curve: ...) define el rango de activación',
      'Los Intervals pueden solaparse para efectos sutiles',
      'Ideal para listas, menús, pantallas de carga',
    ],
    codeSnippet: '''
class StaggeredListDemo extends StatefulWidget {
  @override
  State<StaggeredListDemo> createState() => _State();
}

class _State extends State<StaggeredListDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  // Animaciones con intervalos escalonados
  late Animation<double> _item1Opacity;
  late Animation<double> _item2Opacity;
  late Animation<double> _item3Opacity;
  late Animation<Offset> _item1Slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1500),
    );

    // Item 1: aparece primero (0% → 30% del tiempo)
    _item1Opacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: Interval(0.0, 0.3, curve: Curves.easeIn),
      ),
    );

    // Item 2: aparece en medio (20% → 60% del tiempo)
    _item2Opacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: Interval(0.2, 0.6, curve: Curves.easeIn),
      ),
    );

    // Item 3: aparece al final (40% → 100% del tiempo)
    _item3Opacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: Interval(0.4, 1.0, curve: Curves.easeIn),
      ),
    );

    _item1Slide = Tween<Offset>(
      begin: Offset(-0.5, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _ctrl,
      curve: Interval(0.0, 0.4, curve: Curves.easeOut),
    ));

    _ctrl.forward();
  }

  Widget _buildItem(Animation<double> opacity, String text,
      [Animation<Offset>? slide]) {
    Widget item = FadeTransition(
      opacity: opacity,
      child: ListTile(
        leading: Icon(Icons.check_circle, color: Colors.green),
        title: Text(text),
      ),
    );

    if (slide != null) {
      item = SlideTransition(position: slide, child: item);
    }

    return item;
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) => Column(children: [
        _buildItem(_item1Opacity, 'Elemento 1', _item1Slide),
        _buildItem(_item2Opacity, 'Elemento 2'),
        _buildItem(_item3Opacity, 'Elemento 3'),
      ]),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }
}''',
  ),

  Lesson(
    id: 'a2',
    level: Level.advanced,
    title: 'CustomPainter Animation',
    description: 'Dibuja y anima gráficos personalizados en el canvas.',
    concept: 'Custom Drawing',
    explanation:
        'CustomPainter te da acceso directo al canvas de Flutter para dibujar formas, '
        'rutas y gráficos completamente personalizados. Combinado con un AnimationController, '
        'puedes crear animaciones únicas imposibles con widgets estándar. '
        'El método paint() se ejecuta en cada frame.',
    keyPoints: [
      'paint() recibe Canvas y Size',
      'shouldRepaint() optimiza el redibujado',
      'Usa Paint para definir color, trazo, relleno',
      'Path permite dibujar formas complejas',
    ],
    codeSnippet: '''
class WaveAnimation extends CustomPainter {
  final double progress; // 0.0 a 1.0 del controller

  WaveAnimation({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue.withOpacity(0.7)
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, size.height * 0.5);

    // Dibujar ola usando senos
    for (double x = 0; x <= size.width; x++) {
      final y = size.height * 0.5 +
          30 * math.sin((x / size.width * 2 * math.pi) +
              (progress * 2 * math.pi));
      path.lineTo(x, y);
    }

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(WaveAnimation old) =>
      old.progress != progress;
}

// Uso:
AnimatedBuilder(
  animation: _ctrl,
  builder: (_, __) => CustomPaint(
    painter: WaveAnimation(progress: _ctrl.value),
    size: Size(300, 200),
  ),
)

// Controller en repeat:
_ctrl = AnimationController(vsync: this, duration: Duration(seconds: 2))
  ..repeat();''',
  ),

  Lesson(
    id: 'a3',
    level: Level.advanced,
    title: 'PageRouteBuilder',
    description: 'Crea transiciones entre pantallas completamente personalizadas.',
    concept: 'Route Transitions',
    explanation:
        'PageRouteBuilder permite definir transiciones de navegación personalizadas '
        'usando un transitionsBuilder. Puedes combinar múltiples transformaciones '
        'para crear efectos únicos al cambiar de pantalla. El animation va de 0.0 a 1.0 '
        'durante la entrada y de 1.0 a 0.0 durante la salida.',
    keyPoints: [
      'transitionsBuilder recibe animation y secondaryAnimation',
      'secondaryAnimation se activa cuando se navega hacia adelante desde esta pantalla',
      'Combina Scale + Fade para efectos profesionales',
      'transitionDuration controla la velocidad',
    ],
    codeSnippet: '''
// Transición con scale + fade personalizada
Route _buildRoute(Widget page) {
  return PageRouteBuilder(
    pageBuilder: (ctx, animation, secondaryAnimation) => page,
    transitionDuration: Duration(milliseconds: 600),
    reverseTransitionDuration: Duration(milliseconds: 400),
    transitionsBuilder: (ctx, animation, secondaryAnim, child) {
      // Curva de entrada
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      );

      // Scale: crece de 0.8 a 1.0
      final scale = Tween<double>(
        begin: 0.8,
        end: 1.0,
      ).animate(curved);

      // Fade: de transparente a opaco
      final fade = Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(curved);

      // Slide + fade para la pantalla anterior
      final slideOut = Tween<Offset>(
        begin: Offset.zero,
        end: Offset(-0.3, 0),
      ).animate(secondaryAnim);

      return SlideTransition(
        position: slideOut,
        child: FadeTransition(
          opacity: fade,
          child: ScaleTransition(
            scale: scale,
            child: child,
          ),
        ),
      );
    },
  );
}

// Uso:
Navigator.push(context, _buildRoute(DetailScreen()));''',
  ),

  Lesson(
    id: 'a4',
    level: Level.advanced,
    title: 'Physics-Based Animations',
    description: 'Simula física real: resortes, gravedad y fricción.',
    concept: 'Physics Simulation',
    explanation:
        'Flutter incluye un sistema de simulación física que permite crear animaciones '
        'que se sienten naturales. SpringSimulation simula un resorte con rigidez y amortiguación. '
        'GravitySimulation simula caída libre. FrictionSimulation simula desaceleración por fricción. '
        'AnimationController.animateWith() ejecuta la simulación.',
    keyPoints: [
      'SpringSimulation(spring, start, end, velocity)',
      'SpringDescription(mass, stiffness, damping)',
      'animateWith() usa la física en vez de una curva',
      'La duración la determina la física, no tú',
    ],
    codeSnippet: '''
import 'package:flutter/physics.dart';

class SpringBallDemo extends StatefulWidget {
  @override
  State<SpringBallDemo> createState() => _State();
}

class _State extends State<SpringBallDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  double _dragPosition = 0.0;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      lowerBound: -500.0,
      upperBound: 500.0,
    );
  }

  void _onDragEnd(DragEndDetails details) {
    // Definir el resorte: rígido y bien amortiguado
    final spring = SpringDescription(
      mass: 1.0,
      stiffness: 200.0, // rigidez
      damping: 20.0,    // amortiguación
    );

    final simulation = SpringSimulation(
      spring,
      _ctrl.value,  // posición actual
      0.0,          // posición objetivo (centro)
      details.velocity.pixelsPerSecond.dy * 0.1,
    );

    _ctrl.animateWith(simulation);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onVerticalDragUpdate: (d) {
        _ctrl.value += d.delta.dy;
      },
      onVerticalDragEnd: _onDragEnd,
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (_, child) => Transform.translate(
          offset: Offset(0, _ctrl.value),
          child: child,
        ),
        child: Container(
          width: 80, height: 80,
          decoration: BoxDecoration(
            color: Colors.deepPurple,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }
}''',
  ),

  // ─── EXPERTO ──────────────────────────────────────────────────────────────
  Lesson(
    id: 'e1',
    level: Level.expert,
    title: 'Rive Animations',
    description: 'Integra animaciones vectoriales interactivas desde Rive.',
    concept: 'Rive / Lottie',
    explanation:
        'Rive (antes Flare) es una herramienta de animación vectorial diseñada para apps. '
        'Permite crear animaciones con State Machines que responden a inputs del usuario. '
        'Las animaciones Rive son vectoriales (escalan perfectamente) y muy eficientes. '
        'El paquete rive permite controlarlas desde Flutter con inputs y triggers.',
    keyPoints: [
      'Añade: rive: ^0.12.0 en pubspec.yaml',
      'StateMachine inputs: Bool, Number, Trigger',
      'RiveAnimation.network() o .asset() para cargar',
      'SMIBool, SMINumber, SMITrigger para control',
    ],
    codeSnippet: '''
import 'package:rive/rive.dart';

class RiveButtonDemo extends StatefulWidget {
  @override
  State<RiveButtonDemo> createState() => _State();
}

class _State extends State<RiveButtonDemo> {
  Artboard? _artboard;
  StateMachineController? _controller;
  SMIBool? _isPressed;
  SMITrigger? _successTrigger;

  @override
  void initState() {
    super.initState();
    _loadRive();
  }

  Future<void> _loadRive() async {
    final file = await RiveFile.asset('assets/button.riv');
    final artboard = file.mainArtboard;

    final ctrl = StateMachineController.fromArtboard(
      artboard,
      'ButtonStateMachine',
    );

    if (ctrl != null) {
      artboard.addController(ctrl);
      _isPressed = ctrl.findInput<bool>('isPressed') as SMIBool;
      _successTrigger = ctrl.findInput<bool>('success') as SMITrigger;
    }

    setState(() => _artboard = artboard);
  }

  @override
  Widget build(BuildContext context) {
    if (_artboard == null) return CircularProgressIndicator();

    return GestureDetector(
      onTapDown: (_) => _isPressed?.change(true),
      onTapUp: (_) {
        _isPressed?.change(false);
        _successTrigger?.fire(); // dispara animación de éxito
      },
      child: SizedBox(
        width: 200, height: 80,
        child: Rive(artboard: _artboard!),
      ),
    );
  }
}''',
  ),

  Lesson(
    id: 'e2',
    level: Level.expert,
    title: 'AnimationMixin (flutter_animate)',
    description: 'Encadena efectos de animación con sintaxis fluida.',
    concept: 'flutter_animate Package',
    explanation:
        'El paquete flutter_animate proporciona una API fluida para encadenar efectos '
        'de animación sobre cualquier widget. Con .animate() y métodos como .fadeIn(), '
        '.slideX(), .scale() puedes crear secuencias complejas en pocas líneas. '
        'Es ideal para animaciones de UI sin escribir AnimationController manualmente.',
    keyPoints: [
      'Añade: flutter_animate: ^4.3.0 en pubspec.yaml',
      '.animate() convierte cualquier widget en animable',
      '.then() encadena efectos en secuencia',
      'delay, duration, curve por efecto individualmente',
    ],
    codeSnippet: '''
import 'package:flutter_animate/flutter_animate.dart';

// Animación de entrada compleja en una sola expresión:
Text('¡Bienvenido!')
  .animate()
  .fadeIn(duration: 600.ms)
  .slideY(begin: -0.3, end: 0, curve: Curves.easeOut)
  .then(delay: 200.ms)
  .shimmer(duration: 800.ms, color: Colors.white38)

// Lista escalonada con delay automático:
ListView.builder(
  itemBuilder: (_, i) => ListTile(title: Text('Item \$i'))
    .animate(delay: (100 * i).ms) // delay escalonado
    .fadeIn()
    .slideX(begin: 0.2),
)

// Efecto de shake personalizado:
IconButton(
  onPressed: _onError,
  icon: Icon(Icons.error),
)
.animate(target: _hasError ? 1.0 : 0.0)
.shakeX(amount: 10, hz: 5, duration: 500.ms)

// Efecto flip 3D:
Container(child: Image.asset('card.png'))
  .animate(onPlay: (ctrl) => ctrl.repeat(reverse: true))
  .flip(duration: 1200.ms, curve: Curves.easeInOut)''',
  ),

  Lesson(
    id: 'e3',
    level: Level.expert,
    title: 'Shader Animations (GLSL)',
    description: 'Efectos visuales avanzados con Fragment Shaders personalizados.',
    concept: 'Fragment Shaders',
    explanation:
        'Flutter 3.7+ permite escribir Fragment Shaders en GLSL que se ejecutan en la GPU. '
        'Esto habilita efectos visuales imposibles con el canvas normal: líquidos, '
        'distorsiones, efectos de plasma, desenfoque personalizado y más. '
        'Los shaders reciben uniforms de Flutter incluyendo tiempo e imagen.',
    keyPoints: [
      'Crea archivos .frag con código GLSL',
      'Declara en pubspec.yaml bajo flutter > shaders',
      'FragmentProgram.fromAsset() carga el shader',
      'Pasa uniforms: tiempo, resolución, texturas',
    ],
    codeSnippet: '''
// archivo: shaders/plasma.frag
#include <flutter/runtime_effect.glsl>

uniform float uTime;
uniform vec2 uResolution;
out vec4 fragColor;

void main() {
  vec2 uv = FlutterFragCoord().xy / uResolution;

  // Efecto plasma
  float r = sin(uv.x * 10.0 + uTime) * 0.5 + 0.5;
  float g = sin(uv.y * 8.0 + uTime * 1.3) * 0.5 + 0.5;
  float b = sin((uv.x + uv.y) * 6.0 + uTime * 0.7) * 0.5 + 0.5;

  fragColor = vec4(r, g, b, 1.0);
}

// pubspec.yaml:
flutter:
  shaders:
    - shaders/plasma.frag

// Dart - cargar y usar el shader:
class PlasmaWidget extends StatefulWidget { ... }

class _State extends State<PlasmaWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  FragmentShader? _shader;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: Duration(seconds: 10))
      ..repeat();
    _loadShader();
  }

  Future<void> _loadShader() async {
    final program = await FragmentProgram.fromAsset('shaders/plasma.frag');
    setState(() => _shader = program.fragmentShader());
  }

  @override
  Widget build(BuildContext context) {
    if (_shader == null) return SizedBox.shrink();
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) {
        _shader!
          ..setFloat(0, _ctrl.value * 10.0) // uTime
          ..setFloat(1, 300.0)              // uResolution.x
          ..setFloat(2, 300.0);             // uResolution.y
        return CustomPaint(
          painter: ShaderPainter(_shader!),
          size: Size(300, 300),
        );
      },
    );
  }
}

class ShaderPainter extends CustomPainter {
  final FragmentShader shader;
  ShaderPainter(this.shader);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..shader = shader,
    );
  }

  @override
  bool shouldRepaint(_) => true;
}''',
  ),

  Lesson(
    id: 'e4',
    level: Level.expert,
    title: 'Gesture + Physics Choreography',
    description: 'Crea experiencias interactivas con gestos y física combinados.',
    concept: 'Advanced Choreography',
    explanation:
        'El nivel experto combina todo: GestureDetector para capturar interacciones, '
        'SpringSimulation para física realista, CustomPainter para rendering personalizado '
        'y múltiples AnimationControllers coordinados. El resultado son interfaces que '
        'se sienten vivas y responden naturalmente al usuario.',
    keyPoints: [
      'Usa GestureDetector.onPanUpdate para drag libre',
      'Combina múltiples controllers con AnimationGroup',
      'Usa Ticker directamente para control total del frame',
      'TickerFuture permite await de animaciones',
    ],
    codeSnippet: '''
import 'package:flutter/physics.dart';
import 'dart:math' as math;

class MagneticButton extends StatefulWidget {
  final Widget child;
  const MagneticButton({required this.child});

  @override
  State<MagneticButton> createState() => _State();
}

class _State extends State<MagneticButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  Offset _position = Offset.zero;
  Offset _targetPosition = Offset.zero;

  @override
  void initState() {
    super.initState();
    // Usar Ticker directamente para máximo control
    _ctrl = AnimationController(vsync: this)
      ..addListener(_updatePosition);
    _ctrl.repeat();
  }

  void _updatePosition() {
    setState(() {
      // Interpolación suave hacia el objetivo (lerp)
      _position = Offset.lerp(_position, _targetPosition, 0.15)!;
    });
  }

  void _onHover(PointerEvent event, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final delta = event.localPosition - center;
    final distance = delta.distance;
    const magnetRadius = 80.0;
    const magnetStrength = 0.4;

    if (distance < magnetRadius) {
      // Atracción magnética hacia el cursor
      _targetPosition = delta * magnetStrength;
    } else {
      _targetPosition = Offset.zero;
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) => MouseRegion(
        onHover: (e) => _onHover(e, constraints.biggest),
        onExit: (_) => _targetPosition = Offset.zero,
        child: Transform.translate(
          offset: _position,
          child: widget.child,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }
}

// Uso: envuelve cualquier widget con efecto magnético
MagneticButton(
  child: ElevatedButton(
    onPressed: () {},
    child: Text('Pásame el cursor'),
  ),
)''',
  ),
];
