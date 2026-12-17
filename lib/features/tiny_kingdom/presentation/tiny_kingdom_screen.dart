import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../app/config/app_constants.dart';
import '../../../app/router/route_paths.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../core/guidance/game_guidance_notifier.dart';
import '../../../core/guidance/game_guidance_registry.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/game_guidance_overlay.dart';
import '../../../core/widgets/pause_modal.dart';
import '../../../core/widgets/star_display.dart';
import '../domain/kingdom_tile.dart';
import '../domain/tiny_kingdom_level_factory.dart';
import 'providers/tiny_kingdom_notifier.dart';
import 'providers/tiny_kingdom_state.dart';
import 'widgets/kingdom_canvas_painter.dart';

class TinyKingdomScreen extends ConsumerWidget {
  final int levelNumber;

  const TinyKingdomScreen({
    super.key,
    required this.levelNumber,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(tinyKingdomNotifierProvider(levelNumber));
    final notifier = ref.read(tinyKingdomNotifierProvider(levelNumber).notifier);

    final guidanceState = ref.watch(gameGuidanceNotifierProvider(AppConstants.gameTinyKingdom));
    final guidanceNotifier = ref.read(gameGuidanceNotifierProvider(AppConstants.gameTinyKingdom).notifier);

    return PopScope(
      canPop: !state.hasPendingCompletion,
      child: _buildScaffold(context, ref, state, notifier, guidanceState, guidanceNotifier),
    );
  }

  Widget _buildScaffold(
    BuildContext context,
    WidgetRef ref,
    TinyKingdomState state,
    TinyKingdomNotifier notifier,
    GameGuidanceState guidanceState,
    GameGuidanceNotifier guidanceNotifier,
  ) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                // Top HUD Bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                  child: Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.arrow_back_rounded, color: AppColors.textPrimary),
                        tooltip: 'Back',
                        onPressed: state.hasPendingCompletion ? null : () => context.pop(),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'LEVEL ${state.levelNumber}: ${state.title.toUpperCase()}',
                              style: AppTypography.titleMedium.copyWith(color: AppColors.textPrimary),
                            ),
                            const SizedBox(height: 2),
                            Wrap(
                              spacing: 12,
                              runSpacing: 2,
                              children: [
                                Text(
                                  'Gold: \$${state.board.gold} / \$${state.board.targetGold}',
                                  style: AppTypography.bodyMedium.copyWith(
                                    color: state.board.gold >= state.board.targetGold
                                        ? AppColors.energyActive
                                        : AppColors.textSecondary,
                                  ),
                                ),
                                Text(
                                  'Turns: ${state.turnCount}/${state.maxTurns}',
                                  style: AppTypography.bodyMedium.copyWith(color: AppColors.primary),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.help_outline_rounded, color: AppColors.gameTinyKingdom, size: 26),
                        tooltip: 'How to Play',
                        onPressed: guidanceNotifier.replayGuidance,
                      ),
                      IconButton(
                        icon: Icon(Icons.pause_circle_outline_rounded, color: AppColors.textPrimary, size: 28),
                        tooltip: 'Pause',
                        onPressed: state.isCompleted ? null : () {
                          notifier.togglePause();
                          PauseModal.show(
                            context: context,
                            gameTitle: 'Tiny Kingdom',
                            levelNumber: state.levelNumber,
                            onResume: notifier.togglePause,
                            onRestart: notifier.reset,
                            onExit: () => context.go(RoutePaths.hub),
                            onHowToPlay: guidanceNotifier.replayGuidance,
                          );
                        },
                      ),
                    ],
                  ),
                ),

                Divider(color: AppColors.borderSubtle, height: 1),

                // Building Selection Palette (Scrollable to prevent overflow)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                  color: AppColors.surfaceCard,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        BuildingType.farm,
                        BuildingType.mill,
                        BuildingType.house,
                        BuildingType.market,
                      ].map((bType) {
                        final isSelected = state.selectedBuilding == bType;
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                          child: ChoiceChip(
                            label: Text('${bType.displayName.toUpperCase()} (\$${bType.cost})'),
                            selected: isSelected,
                            selectedColor: AppColors.primary,
                            onSelected: (_) => notifier.selectBuilding(bType),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),

                // Hex Grid Viewport
                Expanded(
                  child: Stack(
                    children: [
                      GestureDetector(
                        onTapUp: (details) {
                          if (state.isCompleted || state.isFailed || state.hasPendingCompletion) return;
                          final size = MediaQuery.of(context).size;
                          final tileSize = (size.width - 48) / state.board.width;
                          final x = ((details.localPosition.dx - 24) / tileSize).floor();
                          final y = ((details.localPosition.dy - 24) / tileSize).floor();

                          if (x >= 0 && x < state.board.width && y >= 0 && y < state.board.height) {
                            notifier.placeBuilding(x, y);
                          }
                        },
                        child: CustomPaint(
                          size: Size.infinite,
                          painter: KingdomCanvasPainter(board: state.board),
                        ),
                      ),

                      if (state.hasPendingCompletion)
                        _buildSavingOverlay(state, notifier),

                      // Victory Overlay
                      if (state.isSolved)
                        _buildVictoryOverlay(context, state, notifier),

                      // Defeat Overlay
                      if (state.isFailed && !state.isSolved)
                        _buildDefeatOverlay(context, state, notifier),
                    ],
                  ),
                ),

                // Bottom Controls
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceCard,
                    border: Border(top: BorderSide(color: AppColors.borderSubtle)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.refresh_rounded),
                        color: state.hasPendingCompletion ? AppColors.energyInactive : AppColors.textPrimary,
                        onPressed: state.hasPendingCompletion ? null : notifier.reset,
                        tooltip: 'Reset Settlement',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Guidance Overlay
          if (guidanceState.isVisible)
            GameGuidanceOverlay(
              config: GameGuidanceRegistry.getConfig(AppConstants.gameTinyKingdom),
              onCompleted: guidanceNotifier.completeGuidance,
              onSkipped: guidanceNotifier.completeGuidance,
            ),
        ],
      ),
    );
  }

  Widget _buildSavingOverlay(
    TinyKingdomState state,
    TinyKingdomNotifier notifier,
  ) {
    return Container(
      color: Colors.black.withValues(alpha: 0.75),
      child: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 32),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.surfaceCard,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.borderSubtle),
          ),
          child: state.isSavingCompletion
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(height: 16),
                    Text('Saving your result...', style: AppTypography.bodyMedium),
                  ],
                )
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      state.completionError!,
                      style: AppTypography.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    AppButton(
                      label: 'Retry',
                      onPressed: notifier.retryCompletion,
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildVictoryOverlay(
    BuildContext context,
    TinyKingdomState state,
    TinyKingdomNotifier notifier,
  ) {
    return Container(
      color: Colors.black.withValues(alpha: 0.75),
      child: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 32),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.surfaceCard,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.energyActive, width: 2),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.castle_rounded, color: AppColors.starGold, size: 64),
              const SizedBox(height: 12),
              Text(
                'KINGDOM PROSPEROUS!',
                style: AppTypography.displayMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              StarDisplay(earnedStars: state.earnedStars, starSize: 36),
              const SizedBox(height: 16),
              Text(
                '+${state.earnedXp} XP   •   +${state.earnedCoins} Coins',
                style: AppTypography.titleMedium.copyWith(color: AppColors.secondary),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: AppButton(
                      label: 'Rebuild',
                      icon: Icons.refresh_rounded,
                      variant: AppButtonVariant.outline,
                      onPressed: notifier.reset,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AppButton(
                      label: 'Next',
                      icon: Icons.arrow_forward_rounded,
                      variant: AppButtonVariant.primary,
                      onPressed: () {
                        if (levelNumber < TinyKingdomLevelFactory.levelCount) {
                          context.go(RoutePaths.tinyKingdomLevel(levelNumber + 1));
                        } else {
                          context.pop();
                        }
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDefeatOverlay(
    BuildContext context,
    TinyKingdomState state,
    TinyKingdomNotifier notifier,
  ) {
    return Container(
      color: Colors.black.withValues(alpha: 0.75),
      child: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 32),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.surfaceCard,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.stressCritical, width: 2),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.monetization_on_outlined, color: AppColors.stressCritical, size: 64),
              const SizedBox(height: 12),
              Text(
                'GOLD DEFICIT',
                style: AppTypography.displayMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Exceeded turn budget without reaching gold target.',
                style: AppTypography.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              AppButton(
                label: 'Try Again',
                icon: Icons.refresh_rounded,
                variant: AppButtonVariant.primary,
                onPressed: notifier.reset,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
