import 'package:flutter/material.dart';

enum Level { basic, intermediate, advanced, expert }

extension LevelExtension on Level {
  String get label {
    switch (this) {
      case Level.basic:
        return 'Básico';
      case Level.intermediate:
        return 'Intermedio';
      case Level.advanced:
        return 'Avanzado';
      case Level.expert:
        return 'Experto';
    }
  }

  Color get color {
    switch (this) {
      case Level.basic:
        return const Color(0xFF4CAF50);
      case Level.intermediate:
        return const Color(0xFF2196F3);
      case Level.advanced:
        return const Color(0xFFFF9800);
      case Level.expert:
        return const Color(0xFFE91E63);
    }
  }

  String get emoji {
    switch (this) {
      case Level.basic:
        return '🌱';
      case Level.intermediate:
        return '⚡';
      case Level.advanced:
        return '🔥';
      case Level.expert:
        return '💎';
    }
  }
}

class Lesson {
  final String id;
  final String title;
  final String description;
  final Level level;
  final String concept;
  final String codeSnippet;
  final String explanation;
  final List<String> keyPoints;

  const Lesson({
    required this.id,
    required this.title,
    required this.description,
    required this.level,
    required this.concept,
    required this.codeSnippet,
    required this.explanation,
    required this.keyPoints,
  });
}
