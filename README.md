# 🎬 Flutter Animations Academy

Una app completa para aprender animaciones en Flutter desde **básico hasta experto**, con demos interactivas, código real y herramientas de exploración.

---

## 📱 Estructura de la app

```
lib/
├── main.dart                          # Entry point
├── models/
│   └── lesson.dart                    # Modelo Lesson + enum Level
├── data/
│   └── lessons_data.dart              # 12 lecciones con código real
├── screens/
│   ├── home_screen.dart               # Pantalla principal con tabs + nav
│   ├── lesson_detail_screen.dart      # Demo + Teoría + Código
│   ├── curves_explorer_screen.dart    # Explorador de 16 curvas
│   └── playground_screen.dart        # Sandbox de parámetros
└── widgets/
    ├── animated_header.dart           # Header con logo giratorio
    ├── lesson_card.dart               # Tarjeta con animación de entrada
    └── animation_demos.dart           # 12 demos interactivas en vivo
```

---

## 🚀 Cómo ejecutar

```bash
flutter pub get
flutter run
```

**Requisitos:** Flutter 3.7+ · Dart 3.0+

---

## 📚 Contenido por nivel

### 🌱 Básico — Animaciones implícitas
| # | Lección | Concepto |
|---|---------|---------|
| 1 | AnimatedContainer | Tamaño, color, borde automáticos |
| 2 | AnimatedOpacity | Fade in / fade out |
| 3 | AnimatedAlign | Posicionamiento suave |
| 4 | TweenAnimationBuilder | Cualquier valor sin controlador |

### ⚡ Intermedio — Animaciones explícitas
| # | Lección | Concepto |
|---|---------|---------|
| 5 | AnimationController | El motor de las animaciones |
| 6 | Tween & CurvedAnimation | Rangos y curvas matemáticas |
| 7 | SlideTransition & FadeTransition | Widgets de transición |
| 8 | Hero Animation | Transición entre pantallas |

### 🔥 Avanzado — Técnicas complejas
| # | Lección | Concepto |
|---|---------|---------|
| 9 | Staggered Animations | Secuencias con Interval |
| 10 | CustomPainter Animation | Dibujo en el canvas |
| 11 | PageRouteBuilder | Transiciones de pantalla custom |
| 12 | Physics-Based Animations | SpringSimulation, GravitySimulation |

### 💎 Experto — Nivel profesional
| # | Lección | Concepto |
|---|---------|---------|
| 13 | Rive Animations | Vectores con State Machines |
| 14 | flutter_animate | API fluida de efectos |
| 15 | Fragment Shaders (GLSL) | Efectos GPU con .frag |
| 16 | Gesture + Physics Choreography | Interfaces vivas |

---

## 🛠 Herramientas incluidas

### 📈 Explorador de Curvas
- Visualiza gráficamente las 16 curvas de Flutter
- Animación en tiempo real con punto de progreso
- Demo de pelota con cada curva
- Toca una curva para reproducirla

### 🎛 Playground
- Ajusta duración, escala, rotación, colores y curva
- Vista previa en tiempo real
- Opciones de repetición y reversa
- Ideal para experimentar sin código

---

## 📦 Dependencias

```yaml
dependencies:
  flutter:
    sdk: flutter

# Para las lecciones de nivel Experto, añade:
# rive: ^0.12.0           # Lección Rive Animations
# flutter_animate: ^4.3.0  # Lección flutter_animate
```

---

## 🎨 Diseño

- **Fondo:** #0D0D1A (azul noche profundo)
- **Superficie:** #1A1A2E (azul oscuro)
- **Acento principal:** #6C63FF (púrpura)
- **Niveles:**
  - 🌱 Básico → `#4CAF50` Verde
  - ⚡ Intermedio → `#2196F3` Azul
  - 🔥 Avanzado → `#FF9800` Naranja
  - 💎 Experto → `#E91E63` Rosa

---

## 📝 Notas de implementación

- Las **12 demos en vivo** están en `animation_demos.dart` y se ejecutan dentro de la app
- Cada lección tiene **3 tabs**: Demo interactiva · Teoría · Código copiable
- Los **Shaders GLSL** requieren Flutter 3.7+ y archivos `.frag` en assets
- Las animaciones de entrada de las tarjetas usan **Staggered** con delay por índice
- El **Hero Demo** navega a una pantalla real dentro de la lección
- La **Physics Demo** usa `SpringSimulation` con drag gesture real

---

## 💡 Tips de estudio

1. **Empieza por Básico** aunque ya sepas Flutter — los fundamentos importan
2. **Experimenta en el Playground** antes de escribir código
3. **Copia el código** de cada lección y modifícalo en tu proyecto
4. **Usa el Explorador de Curvas** para elegir la curva correcta para cada situación
5. Para producción: `elasticOut` llama la atención, `easeOut` es lo más natural

---

Hecho con ❤️ y mucho `AnimationController.dispose()`
