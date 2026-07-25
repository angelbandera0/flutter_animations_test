import 'package:flutter/material.dart';
import '../models/lesson.dart';

class LessonCard extends StatefulWidget {
  final Lesson lesson;
  final int index;
  final VoidCallback onTap;

  const LessonCard({
    super.key,
    required this.lesson,
    required this.index,
    required this.onTap,
  });

  @override
  State<LessonCard> createState() => _LessonCardState();
}

class _LessonCardState extends State<LessonCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fadeIn;
  late Animation<Offset> _slideIn;
  bool _pressed = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 400 + (widget.index * 80)),
    );

    _fadeIn = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOut),
    );

    _slideIn = Tween<Offset>(
      begin: const Offset(0.08, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));

    // Delay escalonado por índice
    Future.delayed(Duration(milliseconds: widget.index * 60), () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final level = widget.lesson.level;

    return FadeTransition(
      opacity: _fadeIn,
      child: SlideTransition(
        position: _slideIn,
        child: GestureDetector(
          onTapDown: (_) => setState(() => _pressed = true),
          onTapUp: (_) {
            setState(() => _pressed = false);
            widget.onTap();
          },
          onTapCancel: () => setState(() => _pressed = false),
          child: AnimatedScale(
            scale: _pressed ? 0.97 : 1.0,
            duration: const Duration(milliseconds: 120),
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A2E),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: level.color.withOpacity(0.25),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: level.color.withOpacity(0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    _buildIcon(level),
                    const SizedBox(width: 14),
                    Expanded(child: _buildContent()),
                    _buildArrow(level),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIcon(Level level) {
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            level.color.withOpacity(0.3),
            level.color.withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: level.color.withOpacity(0.3)),
      ),
      child: Center(
        child: Text(
          _getConceptIcon(widget.lesson.concept),
          style: const TextStyle(fontSize: 22),
        ),
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Flexible(
              child: Text(
                widget.lesson.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          widget.lesson.description,
          style: const TextStyle(
            color: Colors.white54,
            fontSize: 12,
            height: 1.4,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: widget.lesson.level.color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            widget.lesson.concept,
            style: TextStyle(
              color: widget.lesson.level.color,
              fontSize: 10,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildArrow(Level level) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Icon(
        Icons.arrow_forward_ios_rounded,
        color: level.color.withOpacity(0.6),
        size: 14,
      ),
    );
  }

  String _getConceptIcon(String concept) {
    switch (concept) {
      case 'Implicit Animation':
        return '✨';
      case 'Explicit Animation':
        return '⚙️';
      case 'Transition Widgets':
        return '🎬';
      case 'Hero Transitions':
        return '🦸';
      case 'Staggered':
        return '🎯';
      case 'Custom Drawing':
        return '🎨';
      case 'Route Transitions':
        return '🚀';
      case 'Physics Simulation':
        return '🔮';
      case 'Rive / Lottie':
        return '🎭';
      case 'flutter_animate Package':
        return '⚡';
      case 'Fragment Shaders':
        return '🌊';
      case 'Advanced Choreography':
        return '💫';
      default:
        return '📦';
    }
  }
}
