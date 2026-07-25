import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/lesson.dart';
import '../widgets/animation_demos.dart';

class LessonDetailScreen extends StatefulWidget {
  final Lesson lesson;

  const LessonDetailScreen({super.key, required this.lesson});

  @override
  State<LessonDetailScreen> createState() => _LessonDetailScreenState();
}

class _LessonDetailScreenState extends State<LessonDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabs;
  bool _codeCopied = false;

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lesson = widget.lesson;
    final level = lesson.level;

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(lesson, level),
            _buildTabBar(level),
            Expanded(
              child: TabBarView(
                controller: _tabs,
                children: [
                  _buildDemoTab(lesson),
                  _buildExplanationTab(lesson, level),
                  _buildCodeTab(lesson, level),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(Lesson lesson, Level level) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: level.color.withOpacity(0.2))),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Colors.white70,
                size: 18,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  lesson.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: level.color.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '${level.emoji} ${level.label}',
                        style: TextStyle(
                          color: level.color,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      lesson.concept,
                      style: const TextStyle(
                        color: Colors.white38,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar(Level level) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(10),
      ),
      child: TabBar(
        controller: _tabs,
        indicator: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: level.color.withOpacity(0.25),
          border: Border.all(color: level.color.withOpacity(0.5)),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        labelColor: level.color,
        unselectedLabelColor: Colors.white38,
        labelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
        tabs: const [
          Tab(icon: Icon(Icons.play_circle_outline, size: 18), text: 'Demo'),
          Tab(icon: Icon(Icons.lightbulb_outline, size: 18), text: 'Teoría'),
          Tab(icon: Icon(Icons.code_rounded, size: 18), text: 'Código'),
        ],
      ),
    );
  }

  Widget _buildDemoTab(Lesson lesson) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            constraints: const BoxConstraints(minHeight: 280),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A2E),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: lesson.level.color.withOpacity(0.2)),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(
                        Icons.play_arrow_rounded,
                        color: lesson.level.color,
                        size: 18,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Animación en vivo',
                        style: TextStyle(
                          color: lesson.level.color,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(color: Colors.white10, height: 1),
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: AnimationDemoWidget(lessonId: lesson.id),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildKeyPointsCard(lesson),
        ],
      ),
    );
  }

  Widget _buildKeyPointsCard(Lesson lesson) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.tips_and_updates_outlined,
                color: Color(0xFFFFD700),
                size: 16,
              ),
              SizedBox(width: 6),
              Text(
                'Puntos clave',
                style: TextStyle(
                  color: Color(0xFFFFD700),
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...lesson.keyPoints.map(
            (point) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 5),
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: lesson.level.color,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      point,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExplanationTab(Lesson lesson, Level level) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  level.color.withOpacity(0.15),
                  level.color.withOpacity(0.03),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: level.color.withOpacity(0.2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '¿Qué es ${lesson.title}?',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  lesson.explanation,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    height: 1.7,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildWhenToUseTile(lesson, level),
          const SizedBox(height: 16),
          _buildKeyPointsCard(lesson),
        ],
      ),
    );
  }

  Widget _buildWhenToUseTile(Lesson lesson, Level level) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.check_circle_outline, color: level.color, size: 16),
              const SizedBox(width: 6),
              Text(
                'Concepto: ${lesson.concept}',
                style: TextStyle(
                  color: level.color,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            lesson.description,
            style: const TextStyle(
              color: Colors.white60,
              fontSize: 13,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCodeTab(Lesson lesson, Level level) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              const Icon(Icons.code_rounded, color: Colors.white38, size: 14),
              const SizedBox(width: 6),
              Text(
                '${lesson.title}.dart',
                style: const TextStyle(color: Colors.white38, fontSize: 12),
              ),
              const Spacer(),
              GestureDetector(
                onTap: _copyCode,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: _codeCopied
                        ? Colors.green.withOpacity(0.2)
                        : level.color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: _codeCopied
                          ? Colors.green.withOpacity(0.5)
                          : level.color.withOpacity(0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _codeCopied ? Icons.check_rounded : Icons.copy_rounded,
                        color: _codeCopied ? Colors.green : level.color,
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        _codeCopied ? 'Copiado!' : 'Copiar',
                        style: TextStyle(
                          color: _codeCopied ? Colors.green : level.color,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Container(
            margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            decoration: BoxDecoration(
              color: const Color(0xFF0A0A14),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withOpacity(0.05)),
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: _buildSyntaxHighlightedCode(lesson.codeSnippet),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSyntaxHighlightedCode(String code) {
    // Simple syntax highlighting for Flutter/Dart code
    final lines = code.split('\n');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: lines.asMap().entries.map((entry) {
        final line = entry.value;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 1),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 28,
                child: Text(
                  '${entry.key + 1}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontFamily: 'monospace',
                  ),
                ),
              ),
              Expanded(child: _highlightLine(line)),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _highlightLine(String line) {
    // Basic color tokens
    const keywords = [
      'class',
      'extends',
      'with',
      'void',
      'late',
      'final',
      'override',
      'return',
      'super',
      'setState',
      'this',
      'new',
      'const',
      'var',
      'true',
      'false',
      'null',
      'if',
      'else',
      'for',
      'while',
      'async',
      'await',
      'import',
      'package',
      'Future',
    ];

    if (line.trim().startsWith('//')) {
      return Text(
        line,
        style: const TextStyle(
          color: Color(0xFF6A9955),
          fontSize: 12,
          fontFamily: 'monospace',
          height: 1.6,
        ),
      );
    }

    final isComment = line.contains('//');
    final commentIndex = isComment ? line.indexOf('//') : -1;
    final codePart = isComment ? line.substring(0, commentIndex) : line;
    final commentPart = isComment ? line.substring(commentIndex) : '';

    // Check for string literals (simplified)
    final hasString = line.contains("'") || line.contains('"');
    final isDecorator = line.trim().startsWith('@');

    Color lineColor = Colors.white70;
    if (isDecorator) lineColor = const Color(0xFF4EC9B0);

    List<TextSpan> spans = [];

    if (hasString || isDecorator) {
      spans.add(
        TextSpan(
          text: line,
          style: TextStyle(color: lineColor),
        ),
      );
    } else {
      // Word-by-word highlighting
      final words = codePart.split(RegExp(r'(?=\W)|\b'));
      for (final word in words) {
        Color color = Colors.white70;
        if (keywords.contains(word.trim())) {
          color = const Color(0xFF569CD6); // blue for keywords
        } else if (word.trim().endsWith('Controller') ||
            word.trim().endsWith('Animation') ||
            word.trim().endsWith('Tween')) {
          color = const Color(0xFF4EC9B0); // teal for types
        } else if (RegExp(r'^\d+\.?\d*$').hasMatch(word.trim())) {
          color = const Color(0xFFB5CEA8); // green for numbers
        }
        spans.add(
          TextSpan(
            text: word,
            style: TextStyle(color: color),
          ),
        );
      }

      if (commentPart.isNotEmpty) {
        spans.add(
          TextSpan(
            text: commentPart,
            style: const TextStyle(color: Color(0xFF6A9955)),
          ),
        );
      }
    }

    return RichText(
      text: TextSpan(
        style: const TextStyle(
          fontSize: 12,
          fontFamily: 'monospace',
          height: 1.6,
        ),
        children: spans,
      ),
    );
  }

  void _copyCode() async {
    await Clipboard.setData(ClipboardData(text: widget.lesson.codeSnippet));
    setState(() => _codeCopied = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _codeCopied = false);
  }
}
