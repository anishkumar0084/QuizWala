import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';

String galaxyInitials(String name) {
  final List<String> parts =
      name.trim().split(RegExp(r'\s+')).where((String p) => p.isNotEmpty).toList();
  if (parts.isEmpty) {
    return '?';
  }
  if (parts.length == 1) {
    return parts.first.substring(0, 1).toUpperCase();
  }
  return (parts[0].substring(0, 1) + parts[1].substring(0, 1)).toUpperCase();
}

int galaxyLevelFromXp(int score) => (1 + score ~/ 800).clamp(1, 99);

String galaxyFormatScore(int n) => NumberFormat('#,###').format(n);

/// HTML rank list / podium avatar gradients (cycled by name).
LinearGradient galaxyAvatarGradient(String name) {
  final int i = name.hashCode.abs() % 8;
  const List<List<Color>> pairs = <List<Color>>[
    <Color>[Color(0xFF9D174D), QuizGalaxyTokens.pink],
    <Color>[Color(0xFFD97706), QuizGalaxyTokens.gold],
    <Color>[Color(0xFF1D4ED8), Color(0xFF3B82F6)],
    <Color>[Color(0xFF065F46), QuizGalaxyTokens.green],
    <Color>[Color(0xFF7C2D12), Color(0xFFF97316)],
    <Color>[Color(0xFF1E3A5F), QuizGalaxyTokens.cyan],
    <Color>[Color(0xFF4A044E), Color(0xFFA855F7)],
    <Color>[Color(0xFF134E4A), Color(0xFF14B8A6)],
  ];
  final List<Color> c = pairs[i];
  return LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: c,
  );
}

String galaxyHandleFromEmail(String email) {
  final int at = email.indexOf('@');
  final String local = at > 0 ? email.substring(0, at) : email;
  final String safe = local.replaceAll(RegExp(r'[^a-zA-Z0-9_]'), '_');
  return '@${safe}_quizpro';
}
