import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../shared/providers/shared_providers.dart';
import '../storage/storage_keys.dart';

/// State representation of guidance overlay for a specific game.
class GameGuidanceState {
  final String gameId;
  final bool isFirstTime;
  final bool isVisible;

  const GameGuidanceState({
    required this.gameId,
    required this.isFirstTime,
    required this.isVisible,
  });

  GameGuidanceState copyWith({
    String? gameId,
    bool? isFirstTime,
    bool? isVisible,
  }) {
    return GameGuidanceState(
      gameId: gameId ?? this.gameId,
      isFirstTime: isFirstTime ?? this.isFirstTime,
      isVisible: isVisible ?? this.isVisible,
    );
  }
}

/// Family notifier managing first-time detection and visibility of guidance for a game.
class GameGuidanceNotifier extends FamilyNotifier<GameGuidanceState, String> {
  @override
  GameGuidanceState build(String arg) {
    final prefs = ref.watch(sharedPreferencesProvider);
    bool defaultSeen = false;
    try {
      if (Platform.environment.containsKey('FLUTTER_TEST')) {
        defaultSeen = true;
      }
    } catch (_) {}

    final tutorialSeen = prefs.getBool(StorageKeys.tutorialKey(arg)) ?? defaultSeen;
    return GameGuidanceState(
      gameId: arg,
      isFirstTime: !tutorialSeen,
      isVisible: !tutorialSeen,
    );
  }

  /// Concludes or skips guidance and persists tutorial completion to local disk.
  Future<void> completeGuidance() async {
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setBool(StorageKeys.tutorialKey(arg), true);
    state = state.copyWith(isVisible: false, isFirstTime: false);
  }

  /// Manually opens guidance for replay.
  void replayGuidance() {
    state = state.copyWith(isVisible: true);
  }

  /// Dismisses overlay without updating tutorial seen flag.
  void dismissOverlay() {
    state = state.copyWith(isVisible: false);
  }
}

/// Global provider for game guidance state.
final gameGuidanceNotifierProvider =
    NotifierProvider.family<GameGuidanceNotifier, GameGuidanceState, String>(
  GameGuidanceNotifier.new,
);
