import 'package:flutter_test/flutter_test.dart';
import 'package:mindverse/app/config/app_constants.dart';
import 'package:mindverse/core/guidance/game_guidance_registry.dart';
import 'package:mindverse/core/storage/storage_keys.dart';

void main() {
  group('First-Time Player Guidance Architecture', () {
    test('GameGuidanceRegistry contains configurations for all 7 mini-games', () {
      final games = [
        AppConstants.gameCubeLogic,
        AppConstants.gameBridgeMaster,
        AppConstants.gameMazeArchitect,
        AppConstants.gameGearTheory,
        AppConstants.gameTinyKingdom,
        AppConstants.gamePerspective,
        AppConstants.gameMemoryMatrix,
      ];

      for (final gameId in games) {
        final config = GameGuidanceRegistry.getConfig(gameId);
        expect(config.gameId, equals(gameId));
        expect(config.gameName.isNotEmpty, isTrue);
        expect(config.steps.isNotEmpty, isTrue);
        expect(config.totalSteps, greaterThan(0));

        for (final step in config.steps) {
          expect(step.title.isNotEmpty, isTrue);
          expect(step.description.isNotEmpty, isTrue);
        }
      }
    });

    test('StorageKeys generates independent tutorial keys per game', () {
      final key1 = StorageKeys.tutorialKey(AppConstants.gameCubeLogic);
      final key2 = StorageKeys.tutorialKey(AppConstants.gameBridgeMaster);
      expect(key1, isNot(equals(key2)));
      expect(key1, contains(AppConstants.gameCubeLogic));
      expect(key2, contains(AppConstants.gameBridgeMaster));
    });
  });
}
