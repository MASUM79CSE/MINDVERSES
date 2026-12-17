import 'package:flutter/material.dart';
import '../../app/config/app_constants.dart';
import '../../app/theme/app_colors.dart';
import 'game_guidance_config.dart';
import 'guidance_step.dart';

/// Central registry storing game-specific guidance configurations for all 7 mini-games.
class GameGuidanceRegistry {
  GameGuidanceRegistry._();

  static GameGuidanceConfig getConfig(String gameId) {
    return _configs[gameId] ?? _defaultConfig(gameId);
  }

  static final Map<String, GameGuidanceConfig> _configs = {
    // 1. CUBE LOGIC
    AppConstants.gameCubeLogic: const GameGuidanceConfig(
      gameId: AppConstants.gameCubeLogic,
      gameName: 'Cube Logic',
      category: 'Spatial 3D Logic',
      steps: [
        GuidanceStep(
          stepIndex: 0,
          title: '3D Spatial Circuit',
          description: 'Rotate conduit blocks on an isometric 3D cube to deliver electric power from Source generators to all Terminal nodes.',
          icon: Icons.view_in_ar_rounded,
          accentColor: AppColors.primary,
          tipText: 'Drag on the viewport to orbit around the 3D cube.',
        ),
        GuidanceStep(
          stepIndex: 1,
          title: 'Rotating Conduits',
          description: 'Tap any unlocked conduit block to rotate it 90° clockwise. Align matching wire ends to create an unbroken power channel.',
          icon: Icons.rotate_right_rounded,
          accentColor: AppColors.primary,
          tipText: 'Locked conduit blocks cannot be rotated.',
        ),
        GuidanceStep(
          stepIndex: 2,
          title: 'Power Propagation & Win',
          description: 'Power flows automatically through aligned conduits. Connect 100% of Terminal nodes within the move target for maximum stars.',
          icon: Icons.bolt_rounded,
          accentColor: AppColors.energyActive,
          tipText: 'Trace backward from Terminals to discover required tile rotations.',
        ),
      ],
    ),

    // 2. BRIDGE MASTER
    AppConstants.gameBridgeMaster: const GameGuidanceConfig(
      gameId: AppConstants.gameBridgeMaster,
      gameName: 'Bridge Master',
      category: 'Physics Simulation',
      steps: [
        GuidanceStep(
          stepIndex: 0,
          title: 'Truss & Span Construction',
          description: 'Design a load-bearing bridge across the ravine using limited materials and budget before running a vehicle load test.',
          icon: Icons.architecture_rounded,
          accentColor: AppColors.secondary,
          tipText: 'Tap a material type, then tap two joint nodes to build a structural member.',
        ),
        GuidanceStep(
          stepIndex: 1,
          title: 'Structural Materials',
          description: 'Use Road Decks for vehicle wheels, Wood Beams for affordable compression/tension, and Steel Cables for high-tension spans.',
          icon: Icons.build_circle_rounded,
          accentColor: AppColors.secondary,
          tipText: 'Vehicle wheels require a continuous Road Deck path.',
        ),
        GuidanceStep(
          stepIndex: 2,
          title: 'Live Physics Test',
          description: 'Tap "Test Bridge" to release the vehicular convoy. Ensure structural stress remains under threshold without collapsing.',
          icon: Icons.directions_car_rounded,
          accentColor: AppColors.energyActive,
          tipText: 'Triangular truss patterns distribute weight far better than square frames.',
        ),
      ],
    ),

    // 3. MAZE ARCHITECT
    AppConstants.gameMazeArchitect: const GameGuidanceConfig(
      gameId: AppConstants.gameMazeArchitect,
      gameName: 'Maze Architect',
      category: 'Sliding Grid Puzzle',
      steps: [
        GuidanceStep(
          stepIndex: 0,
          title: 'Path Tile Alignment',
          description: 'Swap scrambled path tiles on a grid to construct a continuous open route from the Start Portal to the Exit Gate.',
          icon: Icons.grid_view_rounded,
          accentColor: AppColors.energyActive,
          tipText: 'Tap any movable tile adjacent to an open space to swap positions.',
        ),
        GuidanceStep(
          stepIndex: 1,
          title: 'Portals & Fixed Walls',
          description: 'Green dots represent the Start Portal; Red/Gold portals represent the Exit. Fixed wall tiles cannot be swapped.',
          icon: Icons.meeting_room_rounded,
          accentColor: AppColors.energyActive,
          tipText: 'Plan your tile swaps to preserve spare moves for efficiency.',
        ),
        GuidanceStep(
          stepIndex: 2,
          title: 'Completing the Maze',
          description: 'When an unbroken path is established from Start to Exit, the traveler automatically moves to complete the level.',
          icon: Icons.sports_score_rounded,
          accentColor: AppColors.energyActive,
          tipText: 'Align path tiles closest to the Exit Gate first.',
        ),
      ],
    ),

    // 4. GEAR THEORY
    AppConstants.gameGearTheory: const GameGuidanceConfig(
      gameId: AppConstants.gameGearTheory,
      gameName: 'Gear Theory',
      category: 'Mechanical Kinematics',
      steps: [
        GuidanceStep(
          stepIndex: 0,
          title: 'Rotational Force Transmission',
          description: 'Connect driver motor gears to target flywheels using intermediate gears to achieve the target RPM and direction.',
          icon: Icons.settings_suggest_rounded,
          accentColor: AppColors.gameGearTheory,
          tipText: 'Drag gears from your tray onto grid pins to mesh them.',
        ),
        GuidanceStep(
          stepIndex: 1,
          title: 'Gear Tooth Ratios',
          description: 'Choose Small (12T), Medium (24T), and Large (36T) gears to adjust rotational speed and torque ratios.',
          icon: Icons.alt_route_rounded,
          accentColor: AppColors.gameGearTheory,
          tipText: 'An odd number of intermediate gears preserves rotation direction.',
        ),
        GuidanceStep(
          stepIndex: 2,
          title: 'Flywheel Validation',
          description: 'Ensure all target flywheels rotate in their specified target direction without mechanical binding to win.',
          icon: Icons.check_circle_outline_rounded,
          accentColor: AppColors.energyActive,
          tipText: 'An even number of intermediate gears reverses rotation direction.',
        ),
      ],
    ),

    // 5. TINY KINGDOM
    AppConstants.gameTinyKingdom: const GameGuidanceConfig(
      gameId: AppConstants.gameTinyKingdom,
      gameName: 'Tiny Kingdom',
      category: 'Adjacency Strategy',
      steps: [
        GuidanceStep(
          stepIndex: 0,
          title: 'Hex Grid Settlement',
          description: 'Place building tiles from your upcoming queue onto open hex grid slots to build a thriving kingdom.',
          icon: Icons.castle_rounded,
          accentColor: AppColors.gameTinyKingdom,
          tipText: 'Tap an open hex grid cell to place the current active tile.',
        ),
        GuidanceStep(
          stepIndex: 1,
          title: 'Resource Synergies',
          description: 'Gain bonus score multipliers by placing matching building pairs next to each other (Farm+Mill, House+Market, Castle+Wall).',
          icon: Icons.auto_graph_rounded,
          accentColor: AppColors.gameTinyKingdom,
          tipText: 'Farms next to Mills and Houses next to Markets give massive score bonuses.',
        ),
        GuidanceStep(
          stepIndex: 2,
          title: 'Kingdom Rating',
          description: 'Reach the target synergy score before exhausting your total placement turns to earn 3-star ratings.',
          icon: Icons.workspace_premium_rounded,
          accentColor: AppColors.starGold,
          tipText: 'Cluster Markets surrounded by multiple Houses to maximize points.',
        ),
      ],
    ),

    // 6. PERSPECTIVE
    AppConstants.gamePerspective: const GameGuidanceConfig(
      gameId: AppConstants.gamePerspective,
      gameName: 'Perspective',
      category: 'Optical Parallax',
      steps: [
        GuidanceStep(
          stepIndex: 0,
          title: 'Optical Alignment',
          description: 'Rotate floating 3D spatial fragments until their projected 2D silhouettes visually converge into a target symbol.',
          icon: Icons.remove_red_eye_rounded,
          accentColor: AppColors.gamePerspective,
          tipText: 'Drag smoothly across the viewport to orbit the view angle.',
        ),
        GuidanceStep(
          stepIndex: 1,
          title: 'Convergence Gauge',
          description: 'Watch the alignment percentage meter increase as your view angle approaches the exact target perspective.',
          icon: Icons.speed_rounded,
          accentColor: AppColors.gamePerspective,
          tipText: 'Hold the camera steady once convergence reaches 95% or higher.',
        ),
        GuidanceStep(
          stepIndex: 2,
          title: 'Time Target Efficiency',
          description: 'Align the spatial fragments under the target time limit to secure 3-star mastery.',
          icon: Icons.timer_rounded,
          accentColor: AppColors.starGold,
          tipText: 'Rotate deliberately along one axis at a time for best precision.',
        ),
      ],
    ),

    // 7. MEMORY MATRIX
    AppConstants.gameMemoryMatrix: const GameGuidanceConfig(
      gameId: AppConstants.gameMemoryMatrix,
      gameName: 'Memory Matrix',
      category: 'Cognitive Recall',
      steps: [
        GuidanceStep(
          stepIndex: 0,
          title: 'Memorandum Flash',
          description: 'Observe and memorize the highlighted cell pattern as it flashes briefly on the matrix grid.',
          icon: Icons.memory_rounded,
          accentColor: AppColors.gameMemoryMatrix,
          tipText: 'The flash phase lasts 2 seconds before cells hide.',
        ),
        GuidanceStep(
          stepIndex: 1,
          title: 'Recall Phase',
          description: 'Tap the exact grid cells that were highlighted to reproduce the pattern from memory.',
          icon: Icons.touch_app_rounded,
          accentColor: AppColors.gameMemoryMatrix,
          tipText: 'Avoid tapping unhighlighted cells to maintain flawless recall.',
        ),
        GuidanceStep(
          stepIndex: 2,
          title: 'Sequence Mastery',
          description: 'Complete the pattern without wrong selections to earn maximum XP and 3-star level scores.',
          icon: Icons.military_tech_rounded,
          accentColor: AppColors.starGold,
          tipText: 'Group cells into spatial shapes (e.g., L-shapes or lines) to remember faster.',
        ),
      ],
    ),
  };

  static GameGuidanceConfig _defaultConfig(String gameId) {
    return GameGuidanceConfig(
      gameId: gameId,
      gameName: 'Puzzle Guide',
      category: 'Brain Puzzle',
      steps: const [
        GuidanceStep(
          stepIndex: 0,
          title: 'How to Play',
          description: 'Solve the primary puzzle objectives to complete the level and earn stars.',
          icon: Icons.help_outline_rounded,
          accentColor: AppColors.primary,
          tipText: 'Complete targets under move limits for extra rewards.',
        ),
      ],
    );
  }
}
