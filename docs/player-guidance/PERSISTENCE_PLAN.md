# MINDVERSE — First-Time Guidance Persistence Plan

Data architecture & state lifecycle for first-time tutorial tracking across all 7 mini-games.

---

## 1. Storage Keys & Schema
Tutorial completion state is persisted locally using `SharedPreferences` and Sembast local database:

```dart
/// Key pattern for tracking completed/skipped guidance status per game.
String tutorialKey(String gameId) => 'has_seen_tutorial_$gameId';
```

### Storage Key Inventory
- `has_seen_tutorial_cube_logic`: `bool`
- `has_seen_tutorial_bridge_master`: `bool`
- `has_seen_tutorial_maze_architect`: `bool`
- `has_seen_tutorial_gear_theory`: `bool`
- `has_seen_tutorial_tiny_kingdom`: `bool`
- `has_seen_tutorial_perspective`: `bool`
- `has_seen_tutorial_memory_matrix`: `bool`

---

## 2. Detection & Lifecycle Architecture

```
                    Player Opens Mini-Game
                              │
                              ▼
           Check `hasSeenTutorial(gameId)` in Storage
                              │
             ┌────────────────┴────────────────┐
             ▼                                 ▼
       `false` (First Time)               `true` (Returning)
             │                                 │
             ▼                                 ▼
   Show Guidance Overlay              Start Gameplay Immediately
   (`GlassContainer` Steps)                    │
             │                                 │
    ┌────────┴────────┐                        │
    ▼                 ▼                        │
[Got It]           [Skip]                      │
    │                 │                        │
    └────────┬────────┘                        │
             ▼                                 ▼
   Set `hasSeenTutorial = true`       (Can tap 'Help' icon
   & Launch Gameplay                   in Pause Menu to Replay)
```

---

## 3. Persistence Capabilities & Guarantees
1. **Independent Per-Game Tracking:** Completing or skipping the tutorial for `cube_logic` leaves `bridge_master`, `maze_architect`, etc., untouched.
2. **Offline & App Restart Integrity:** Data is stored on disk locally, guaranteeing tutorial status is remembered offline and across app restarts.
3. **Reset Progress Safety:** Settings → "Reset All Progress" will optionally reset tutorial flags if the player chooses a total fresh start.
4. **Extensibility for Future Games:** Adding a new mini-game automatically utilizes the `tutorialKey(gameId)` generator without code modification.
