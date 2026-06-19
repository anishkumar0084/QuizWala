import 'package:flutter/material.dart';

/// Deterministic icon + gradient per category id for a varied grid look.
abstract class CategoryVisual {
  CategoryVisual._();

  static final List<List<Color>> _gradients = <List<Color>>[
    <Color>[const Color(0xFF6C63FF), const Color(0xFF9B8FFF)],
    <Color>[const Color(0xFFFF6B6B), const Color(0xFFFF8E8E)],
    <Color>[const Color(0xFF00B894), const Color(0xFF55EFC4)],
    <Color>[const Color(0xFF0984E3), const Color(0xFF74B9FF)],
    <Color>[const Color(0xFFFD79A8), const Color(0xFFFFB8D1)],
    <Color>[const Color(0xFFFDCB6E), const Color(0xFFFFEAA7)],
    <Color>[const Color(0xFFA29BFE), const Color(0xFFDCD6FF)],
    <Color>[const Color(0xFF00CEC9), const Color(0xFF81ECEC)],
  ];

  static final List<IconData> _icons = <IconData>[
    Icons.psychology_outlined,
    Icons.science_outlined,
    Icons.public_outlined,
    Icons.sports_esports_outlined,
    Icons.menu_book_outlined,
    Icons.calculate_outlined,
    Icons.history_edu_outlined,
    Icons.lightbulb_outline,
    Icons.auto_awesome_outlined,
    Icons.category_outlined,
  ];

  static int _index(String id) => id.hashCode.abs() % _gradients.length;

  static LinearGradient gradient(String id) {
    final List<Color> c = _gradients[_index(id)];
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: c,
    );
  }

  static List<Color> gradientColors(String id) => _gradients[_index(id)];

  static IconData icon(String id) => _icons[_index(id) % _icons.length];
}
