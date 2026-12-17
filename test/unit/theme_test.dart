import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindverse/app/config/app_constants.dart';
import 'package:mindverse/app/theme/app_colors.dart';
import 'package:mindverse/app/theme/app_theme.dart';
import 'package:mindverse/app/theme/app_typography.dart';
import 'package:mindverse/core/storage/storage_keys.dart';
import 'package:mindverse/shared/providers/shared_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  tearDown(() {
    AppColors.isDark = true;
  });

  group('AppConstants Tests', () {
    test('appName and tagline are configured correctly', () {
      expect(AppConstants.appName, 'MINDVERSE');
      expect(AppConstants.appTagline, 'Think. Solve. Explore.');
      expect(AppConstants.totalCampaignLevels, 90);
      expect(AppConstants.totalCampaignStars, 270);
      expect(AppConstants.cubeLogicTotalLevels, 20);
      expect(AppConstants.bridgeMasterTotalLevels, 15);
      expect(AppConstants.mazeArchitectTotalLevels, 15);
      expect(AppConstants.gearTheoryTotalLevels, 10);
      expect(AppConstants.tinyKingdomTotalLevels, 10);
      expect(AppConstants.perspectiveTotalLevels, 10);
      expect(AppConstants.memoryMatrixTotalLevels, 10);
      expect(
        AppConstants.totalCampaignLevels,
        AppConstants.cubeLogicTotalLevels +
            AppConstants.bridgeMasterTotalLevels +
            AppConstants.mazeArchitectTotalLevels +
            AppConstants.gearTheoryTotalLevels +
            AppConstants.tinyKingdomTotalLevels +
            AppConstants.perspectiveTotalLevels +
            AppConstants.memoryMatrixTotalLevels,
      );
    });
  });

  group('AppTheme Tests', () {
    test('darkTheme initializes with dark brightness and invariant dark colors', () {
      AppColors.isDark = false;
      final theme = AppTheme.darkTheme;
      expect(theme.brightness, Brightness.dark);
      expect(theme.scaffoldBackgroundColor, AppColors.darkBackground);
      expect(theme.colorScheme.primary, AppColors.primary);
      expect(theme.colorScheme.secondary, AppColors.secondary);
      expect(theme.colorScheme.surface, AppColors.darkSurface);
      expect(theme.useMaterial3, isTrue);
    });

    test('lightTheme initializes with Cupertino light palette and surface themes', () {
      AppColors.isDark = true;
      final theme = AppTheme.lightTheme;
      expect(theme.brightness, Brightness.light);
      expect(theme.scaffoldBackgroundColor, AppColors.lightBackground);
      expect(theme.colorScheme.primary, AppColors.primary);
      expect(theme.colorScheme.secondary, AppColors.secondary);
      expect(theme.colorScheme.surface, AppColors.lightSurface);
      expect(theme.dividerTheme.color, AppColors.lightBorderSubtle);
      expect(theme.dialogTheme.backgroundColor, AppColors.lightSurfaceCard);
      expect(theme.useMaterial3, isTrue);
    });

    test('AppColors.syncWithTheme resolves dark, light, and system modes', () {
      AppColors.syncWithTheme(ThemeMode.light, Brightness.dark);
      expect(AppColors.isDark, isFalse);

      AppColors.syncWithTheme(ThemeMode.dark, Brightness.light);
      expect(AppColors.isDark, isTrue);

      AppColors.syncWithTheme(ThemeMode.system, Brightness.light);
      expect(AppColors.isDark, isFalse);

      AppColors.syncWithTheme(ThemeMode.system, Brightness.dark);
      expect(AppColors.isDark, isTrue);
    });

    test('ThemeModeNotifier persists choice and syncs AppColors', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final notifier = ThemeModeNotifier(prefs);

      expect(notifier.state, ThemeMode.system);

      notifier.setThemeMode(ThemeMode.light, Brightness.dark);
      expect(notifier.state, ThemeMode.light);
      expect(prefs.getString(StorageKeys.themeMode), 'light');
      expect(AppColors.isDark, isFalse);

      notifier.setThemeMode(ThemeMode.system, Brightness.light);
      expect(notifier.state, ThemeMode.system);
      expect(prefs.getString(StorageKeys.themeMode), 'system');
      expect(AppColors.isDark, isFalse);

      notifier.setThemeMode(ThemeMode.dark, Brightness.light);
      expect(notifier.state, ThemeMode.dark);
      expect(prefs.getString(StorageKeys.themeMode), 'dark');
      expect(AppColors.isDark, isTrue);
    });

    test('AppTypography provides non-null styles with correct weights', () {
      expect(AppTypography.displayLarge.fontWeight, FontWeight.w800);
      expect(AppTypography.titleLarge.fontWeight, FontWeight.w700);
      expect(AppTypography.bodyLarge.fontWeight, FontWeight.w400);
    });
  });
}
