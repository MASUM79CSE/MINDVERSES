import 'package:flutter/material.dart';

/// Single step model in a mini-game's guidance flow.
class GuidanceStep {
  final int stepIndex;
  final String title;
  final String description;
  final IconData icon;
  final Color? accentColor;
  final String? tipText;

  const GuidanceStep({
    required this.stepIndex,
    required this.title,
    required this.description,
    required this.icon,
    this.accentColor,
    this.tipText,
  });
}
