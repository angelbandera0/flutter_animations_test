import 'package:flutter/material.dart';
import '../models/lesson.dart';
import '../data/lessons_data.dart';
import '../widgets/lesson_card.dart';
import '../widgets/animated_header.dart';
import 'lesson_detail_screen.dart';
import 'curves_explorer_screen.dart';
import 'playground_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _navIndex = 0;
  final List<Level> _levels = Level.values;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _levels.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Lesson> _getLessonsForLevel(Level level) =>
      allLessons.where((l) => l.level == level).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      body: SafeArea(
        child: IndexedStack(
          index: _navIndex,
          children: [
            _buildLessonsTab(),
            const CurvesExplorerScreen(),
            const PlaygroundScreen(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildLessonsTab() {
    return Column(
      children: [
        const AnimatedHeader(),
        const SizedBox(height: 8),
        _buildTabBar(),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: _levels.map((level) {
              final lessons = _getLessonsForLevel(level);
              return _buildLessonList(lessons, level);
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNav() {
    final items = [
      (Icons.school_outlined, Icons.school, 'Lecciones'),
      (Icons.show_chart_outlined, Icons.show_chart, 'Curvas'),
      (Icons.tune_outlined, Icons.tune, 'Playground'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0D0D1A),
        border: Border(
          top: BorderSide(color: Colors.white.withOpacity(0.07)),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 60,
          child: Row(
            children: items.asMap().entries.map((e) {
              final i = e.key;
              final item = e.value;
              final isActive = _navIndex == i;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _navIndex = i),
                  behavior: HitTestBehavior.opaque,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        child: Icon(
                          isActive ? item.$2 : item.$1,
                          key: ValueKey(isActive),
                          color: isActive
                              ? const Color(0xFF6C63FF)
                              : Colors.white30,
                          size: 22,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.$3,
                        style: TextStyle(
                          color: isActive
                              ? const Color(0xFF6C63FF)
                              : Colors.white30,
                          fontSize: 10,
                          fontWeight: isActive
                              ? FontWeight.w700
                              : FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(12),
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: const LinearGradient(
            colors: [Color(0xFF6C63FF), Color(0xFF9C27B0)],
          ),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        labelColor: Colors.white,
        unselectedLabelColor: Colors.white38,
        labelStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
        unselectedLabelStyle: const TextStyle(fontSize: 11),
        tabs: _levels.map((level) {
          return Tab(
            height: 44,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(level.emoji, style: const TextStyle(fontSize: 14)),
                Text(level.label),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildLessonList(List<Lesson> lessons, Level level) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: lessons.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return _buildLevelHeader(level);
        }
        final lesson = lessons[index - 1];
        return LessonCard(
          lesson: lesson,
          index: index - 1,
          onTap: () => Navigator.push(
            context,
            PageRouteBuilder(
              pageBuilder: (_, anim, __) =>
                  LessonDetailScreen(lesson: lesson),
              transitionDuration: const Duration(milliseconds: 500),
              transitionsBuilder: (_, anim, secAnim, child) {
                return FadeTransition(
                  opacity: anim,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.05),
                      end: Offset.zero,
                    ).animate(CurvedAnimation(
                      parent: anim,
                      curve: Curves.easeOut,
                    )),
                    child: child,
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildLevelHeader(Level level) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            level.color.withOpacity(0.2),
            level.color.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: level.color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Text(level.emoji, style: const TextStyle(fontSize: 32)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Nivel ${level.label}',
                  style: TextStyle(
                    color: level.color,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5,
                  ),
                ),
                Text(
                  _getLevelDescription(level),
                  style: const TextStyle(
                    color: Colors.white54,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getLevelDescription(Level level) {
    switch (level) {
      case Level.basic:
        return 'Animaciones implícitas sin controlador · Perfectas para empezar';
      case Level.intermediate:
        return 'AnimationController + Tweens + Hero · Control total del tiempo';
      case Level.advanced:
        return 'Staggered · CustomPainter · Física · Rutas personalizadas';
      case Level.expert:
        return 'Rive · Shaders GLSL · Choreografía · Efectos GPU';
    }
  }
}
