import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindverse/app/theme/app_colors.dart';
import 'package:mindverse/app/theme/app_theme.dart';
import 'package:mindverse/core/storage/storage_keys.dart';
import 'package:mindverse/features/home/presentation/hub_screen.dart';
import 'package:mindverse/features/settings/presentation/about_screen.dart';
import 'package:mindverse/features/settings/presentation/settings_screen.dart';
import 'package:mindverse/shared/models/level_result.dart';
import 'package:mindverse/shared/providers/shared_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/test_storage.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() {
    AppColors.isDark = true;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null);
  });

  testWidgets('SettingsScreen toggles audio/haptics and theme mode cleanly', (tester) async {
    SharedPreferences.setMockInitialValues({
      StorageKeys.themeMode: 'dark',
    });
    final prefs = await SharedPreferences.getInstance();
    final storage = (await tester.runAsync(() => createTestLocalStorage(prefs)))!;
    addTearDown(storage.close);

    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        localStorageServiceProvider.overrideWithValue(storage),
      ],
    );
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: Consumer(
          builder: (context, ref, _) {
            final mode = ref.watch(themeModeProvider);
            AppColors.syncWithTheme(mode, MediaQuery.platformBrightnessOf(context));
            return MaterialApp(
              themeMode: mode,
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              home: const SettingsScreen(),
            );
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Sound Effects'));
    await tester.pumpAndSettle();
    expect(prefs.getBool(StorageKeys.soundEnabled), isFalse);

    await tester.tap(find.text('Music Ambiance'));
    await tester.pumpAndSettle();
    expect(prefs.getBool(StorageKeys.musicEnabled), isFalse);

    await tester.tap(find.text('Tactile Haptic Feedback'));
    await tester.pumpAndSettle();
    expect(prefs.getBool(StorageKeys.hapticEnabled), isFalse);

    await tester.tap(find.text('Light'));
    await tester.pumpAndSettle();
    expect(container.read(themeModeProvider), ThemeMode.light);
    expect(prefs.getString(StorageKeys.themeMode), 'light');
    expect(AppColors.isDark, isFalse);

    await tester.tap(find.text('System'));
    await tester.pumpAndSettle();
    expect(container.read(themeModeProvider), ThemeMode.system);
    expect(prefs.getString(StorageKeys.themeMode), 'system');
  });

  testWidgets('SettingsScreen reset progress clears storage and onboarding flag', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    SharedPreferences.setMockInitialValues({
      StorageKeys.hasCompletedOnboarding: true,
    });
    final prefs = await SharedPreferences.getInstance();
    final storage = (await tester.runAsync(() => createTestLocalStorage(prefs)))!;
    addTearDown(storage.close);

    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        localStorageServiceProvider.overrideWithValue(storage),
      ],
    );
    addTearDown(container.dispose);

    await tester.runAsync(() async {
      await container.read(profileRepositoryProvider).updateProfile(xpToAdd: 250, starsToAdd: 3);
      await container.read(levelProgressRepositoryProvider).saveLevelResult(
            LevelResult(
              gameId: 'cube_logic',
              levelNumber: 1,
              isUnlocked: true,
              isCompleted: true,
              starsEarned: 3,
              firstCompletedAt: DateTime.now().toUtc(),
              lastPlayedAt: DateTime.now().toUtc(),
            ),
          );
    });

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: AppTheme.darkTheme,
          home: const SettingsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Reset All Progress'), 200);
    await tester.ensureVisible(find.text('Reset All Progress'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reset All Progress'));
    await tester.pumpAndSettle();

    expect(find.text('Reset All Progress?'), findsOneWidget);
    await tester.tap(find.text('Reset Everything'));
    await tester.pumpAndSettle();

    expect(find.text('All local progress reset successfully.'), findsOneWidget);
    expect(prefs.getBool(StorageKeys.hasCompletedOnboarding), isNull);
    final profile = await tester.runAsync(
      () => container.read(profileRepositoryProvider).getProfile(),
    );
    expect(profile!.totalXp, 0);
    expect(profile.totalStars, 0);
  });

  testWidgets('AboutScreen and SettingsScreen developer links copy to clipboard in light mode', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    String? copiedText;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        copiedText = (call.arguments as Map)['text'] as String?;
      }
      return null;
    });

    AppColors.syncWithTheme(ThemeMode.light);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const AboutScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('ABOUT MINDVERSE'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Mir Md. Masum'), 200);
    expect(find.text('Mir Md. Masum'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Instagram'), 200);
    await tester.ensureVisible(find.text('Open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    expect(copiedText, 'https://www.instagram.com/mirmd_masum/');
    expect(
      find.text('Opening link: https://www.instagram.com/mirmd_masum/'),
      findsOneWidget,
    );

    await tester.ensureVisible(find.text('Copy').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Copy').first);
    await tester.pumpAndSettle();
    expect(copiedText, 'mirmasum@mail.com');
    expect(find.text('Email copied to clipboard!'), findsOneWidget);

    // Also verify SettingsScreen developer section renders and copies cleanly in light mode.
    SharedPreferences.setMockInitialValues({StorageKeys.themeMode: 'light'});
    final prefs = await SharedPreferences.getInstance();
    final storage = (await tester.runAsync(() => createTestLocalStorage(prefs)))!;
    addTearDown(storage.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          localStorageServiceProvider.overrideWithValue(storage),
        ],
        child: MaterialApp(
          theme: AppTheme.lightTheme,
          home: const SettingsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('mirmasum@mail.com'), 250);
    await tester.ensureVisible(find.text('Copy').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Copy').last);
    await tester.pumpAndSettle();
    expect(copiedText, 'mir_masum');
    expect(find.text('Discord handle copied to clipboard!'), findsOneWidget);
  });

  testWidgets('HubScreen renders cleanly under lightTheme without exceptions', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final storage = (await tester.runAsync(() => createTestLocalStorage(prefs)))!;
    addTearDown(storage.close);

    AppColors.syncWithTheme(ThemeMode.light);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          localStorageServiceProvider.overrideWithValue(storage),
        ],
        child: MaterialApp(
          theme: AppTheme.lightTheme,
          home: const HubScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Cube Logic'), findsOneWidget);
    expect(find.text('DAILY CHALLENGE'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
