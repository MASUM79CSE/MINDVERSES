import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindverse/app/theme/app_theme.dart';
import 'package:mindverse/core/storage/local_storage_service.dart';
import 'package:mindverse/features/cube_logic/presentation/cube_logic_screen.dart';
import 'package:mindverse/features/cube_logic/presentation/providers/cube_logic_notifier.dart';
import 'package:mindverse/shared/models/achievement.dart';
import 'package:mindverse/shared/providers/shared_providers.dart';
import 'package:mindverse/shared/services/achievement_reward_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/test_storage.dart';

class _FailingAchievementRewardService extends AchievementRewardService {
  bool fail = true;

  _FailingAchievementRewardService(super.achievements, super.profiles, super.coins);

  @override
  Future<AchievementRewardResult> grantInTransaction(
    LocalStorageTransaction transaction,
    List<Achievement> achievements,
  ) async {
    final reward = await super.grantInTransaction(transaction, achievements);
    if (fail) throw StateError('injected save failure');
    return reward;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('CubeLogicScreen blocks navigation during completion save/error and disables pause/hint when solved', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final storage = (await tester.runAsync(() => createTestLocalStorage(prefs)))!;
    addTearDown(storage.close);

    late _FailingAchievementRewardService rewardService;
    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        localStorageServiceProvider.overrideWithValue(storage),
        achievementRewardServiceProvider.overrideWith((ref) {
          rewardService = _FailingAchievementRewardService(
            ref.watch(achievementRepositoryProvider),
            ref.watch(profileRepositoryProvider),
            ref.watch(coinEconomyServiceProvider),
          );
          return rewardService;
        }),
      ],
    );
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: AppTheme.darkTheme,
          home: const CubeLogicScreen(levelNumber: 1),
        ),
      ),
    );
    await tester.pump();

    Finder popScopeFinder() => find.descendant(
          of: find.byType(CubeLogicScreen),
          matching: find.byType(PopScope),
        );

    IconButton iconButtonForTooltip(String tooltip) => tester.widget<IconButton>(
          find.ancestor(
            of: find.byTooltip(tooltip),
            matching: find.byType(IconButton),
          ),
        );

    expect(tester.widget<PopScope>(popScopeFinder()).canPop, isTrue);
    expect(iconButtonForTooltip('Back').onPressed, isNotNull);
    expect(iconButtonForTooltip('Pause').onPressed, isNotNull);
    expect(iconButtonForTooltip('Use Hint').onPressed, isNotNull);

    final notifier = container.read(cubeLogicNotifierProvider(1).notifier);
    await tester.runAsync(() async {
      notifier.rotateTile(1, 0, 0);
      notifier.rotateTile(1, 0, 0);
      for (var i = 0; i < 200 && container.read(cubeLogicNotifierProvider(1)).isSavingCompletion; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
    });
    await tester.pump();

    expect(find.text('Could not save your result. Please try again.'), findsOneWidget);
    expect(find.text('Retry Save'), findsOneWidget);
    expect(tester.widget<PopScope>(popScopeFinder()).canPop, isFalse);
    expect(iconButtonForTooltip('Back').onPressed, isNull);
    expect(iconButtonForTooltip('Pause').onPressed, isNull);
    expect(iconButtonForTooltip('Reset Level').onPressed, isNull);
    expect(iconButtonForTooltip('Use Hint').onPressed, isNull);

    rewardService.fail = false;
    await tester.tap(find.text('Retry Save'));
    for (var i = 0; i < 200 && container.read(cubeLogicNotifierProvider(1)).isSavingCompletion; i++) {
      await tester.pump(const Duration(milliseconds: 10));
    }
    await tester.pump();

    expect(find.text('LEVEL COMPLETE!'), findsOneWidget);
    expect(tester.widget<PopScope>(popScopeFinder()).canPop, isTrue);
    expect(iconButtonForTooltip('Back').onPressed, isNotNull);
    expect(iconButtonForTooltip('Pause').onPressed, isNull);
    expect(iconButtonForTooltip('Use Hint').onPressed, isNull);
  });
}
