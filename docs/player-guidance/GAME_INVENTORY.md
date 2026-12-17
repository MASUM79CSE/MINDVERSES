# MINDVERSE — Mini-Game Inventory Audit

**Audit Date:** 2026-11-23  
**Framework:** Flutter (Clean Feature-First Architecture)  

---

## Game Inventory Overview

MINDVERSE contains **7 fully implemented, playable brain puzzle mini-games**, totaling 90 campaign levels.

| Game ID | Game Name | Category | Total Campaign Levels | Primary Mechanic |
|---|---|---|---|---|
| `cube_logic` | **Cube Logic** | Spatial 3D Logic | 20 Levels | Rotate 3D cube & align power conduits between Source & Terminal nodes |
| `bridge_master` | **Bridge Master** | Physics Simulation | 15 Levels | Construct load-bearing trusses under budget & pass vehicular load test |
| `maze_architect` | **Maze Architect** | Sliding Grid Puzzle | 15 Levels | Swap path tiles to connect Start Portal to Exit Gate |
| `gear_theory` | **Gear Theory** | Mechanical Kinematics | 10 Levels | Mesh driver motor to flywheels with small/medium/large gears |
| `tiny_kingdom` | **Tiny Kingdom** | Adjacency Strategy | 10 Levels | Place land/building hexes to maximize adjacency synergy bonuses |
| `perspective` | **Perspective** | Optical Parallax | 10 Levels | Rotate 3D floating fragments to align 2D silhouette convergence |
| `memory_matrix` | **Memory Matrix** | Cognitive Recall | 10 Levels | Memorize & reproduce grid cell patterns after flash delay |

---

## Mini-Game Summary

### 1. Cube Logic
- **Domain:** `lib/features/cube_logic/`
- **Screens:** `CubeLogicScreen`, `Cube3DViewport`
- **Controls:** Drag to rotate 3D camera viewport; tap tile to rotate $90^\circ$ clockwise.

### 2. Bridge Master
- **Domain:** `lib/features/bridge_master/`
- **Screens:** `BridgeMasterScreen`, `BridgeCanvasPainter`
- **Controls:** Tap nodes & material selector (Road Deck, Wood Beam, Steel Cable) to build/delete members; tap "Test Bridge" to release vehicle.

### 3. Maze Architect
- **Domain:** `lib/features/maze_architect/`
- **Screens:** `MazeArchitectScreen`, `MazeBoardPainter`
- **Controls:** Tap adjacent movable path tiles to swap positions with target slot to form an unbroken path.

### 4. Gear Theory
- **Domain:** `lib/features/gear_theory/`
- **Screens:** `GearTheoryScreen`, `GearCanvasPainter`
- **Controls:** Drag gears from tray to grid nodes or tap to swap gear sizes (Small 12T, Medium 24T, Large 36T).

### 5. Tiny Kingdom
- **Domain:** `lib/features/tiny_kingdom/`
- **Screens:** `TinyKingdomScreen`, `KingdomCanvasPainter`
- **Controls:** Tap valid empty hex grid slots to place the current queued building tile (Farm, Mill, House, Market, Castle, Wall).

### 6. Perspective
- **Domain:** `lib/features/perspective/`
- **Screens:** `PerspectiveScreen`, `PerspectiveCanvasPainter`
- **Controls:** Drag horizontally/vertically to adjust 3D view camera angle until floating shapes converge.

### 7. Memory Matrix
- **Domain:** `lib/features/memory_matrix/`
- **Screens:** `MemoryMatrixScreen`, `MemoryCanvasPainter`
- **Controls:** Watch flashing pattern during Memorandum phase; tap grid cells during Recall phase to reproduce sequence.
