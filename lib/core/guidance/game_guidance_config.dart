import 'guidance_step.dart';

/// Configuration containing all instructional steps for a specific mini-game.
class GameGuidanceConfig {
  final String gameId;
  final String gameName;
  final String category;
  final List<GuidanceStep> steps;

  const GameGuidanceConfig({
    required this.gameId,
    required this.gameName,
    required this.category,
    required this.steps,
  });

  int get totalSteps => steps.length;
}
