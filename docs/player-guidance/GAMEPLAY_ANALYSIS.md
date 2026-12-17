# MINDVERSE — Detailed Gameplay Analysis

Detailed breakdown of mechanics, roles, rules, win/loss conditions, and beginner guidance needs across all 7 mini-games.

---

## 1. Cube Logic

* **Category:** 3D Spatial Logic
* **Objective:** Connect energy conduits from Source nodes to all Terminal nodes.
* **Key Elements:**
  * `Source Node`: Generates energy flow.
  * `Terminal Node`: Must receive energy to complete level.
  * `Straight / Corner / T-Junction Conduits`: Rotatable path tiles.
  * `Locked Tiles`: Fixed elements that cannot be rotated.
* **Controls:** 
  * Drag 3D canvas to orbit view around X/Y axes.
  * Tap a non-locked tile to rotate it $90^\circ$ clockwise.
* **Win Condition:** 100% of Terminal nodes connected to a powered Source node.
* **Loss Condition:** Running out of move budget before powering all terminals.
* **Beginner Tip:** Trace backward from the Terminal nodes to see which conduit orientation is required.

---

## 2. Bridge Master

* **Category:** Physics Simulation
* **Objective:** Build a load-bearing bridge across a gap within budget and survive the vehicle crossing.
* **Key Elements:**
  * `Anchors`: Fixed left/right bank attachment points.
  * `Road Deck`: Flat deck member where vehicle wheels travel.
  * `Wood Beam`: Affordable compression/tension structural member.
  * `Steel Cable`: High tensile strength cable for long spans.
* **Controls:**
  * Tap material icon (Road Deck / Wood / Cable).
  * Tap joint A then joint B to construct member.
  * Tap "Test Bridge" to release vehicular convoy.
* **Win Condition:** Vehicle crosses from left anchor to right anchor without structural collapse.
* **Loss Condition:** Bridge structural members snap or vehicle falls into ravine.
* **Beginner Tip:** Triangular truss patterns distribute stress much more efficiently than square frames.

---

## 3. Maze Architect

* **Category:** Sliding Grid Path Puzzle
* **Objective:** Swap path tiles on a grid to form a continuous open route from Start Portal to Exit Gate.
* **Key Elements:**
  * `Start Portal`: Green origin tile.
  * `Exit Gate`: Target destination portal.
  * `Path Tiles`: Straight, Corner, and T-Junction path segments.
  * `Locked Walls`: Obstacle tiles that cannot be moved.
* **Controls:**
  * Tap any movable tile adjacent to an open/swappable slot to exchange their positions.
* **Win Condition:** An uninterrupted path connects Start Portal directly to Exit Gate.
* **Loss Condition:** Exceeding maximum move allowance.
* **Beginner Tip:** Look at the recorded solution hints or focus on aligning tiles near the Exit Gate first.

---

## 4. Gear Theory

* **Category:** Mechanical Kinematics
* **Objective:** Connect input motor gear to output flywheel gears using intermediate gears to achieve required RPM and direction.
* **Key Elements:**
  * `Driver Motor`: Rotates continuously at fixed speed.
  * `Target Flywheel`: Target gear that must rotate in the indicated direction.
  * `Small / Medium / Large Gears`: 12-tooth, 24-tooth, and 36-tooth gears.
* **Controls:**
  * Drag gears from tray to grid pins.
  * Tap placed gears to change size or remove.
* **Win Condition:** All target flywheels mesh and spin in their required rotational directions.
* **Loss Condition:** Gear meshing binding or incorrect rotation direction on target flywheel.
* **Beginner Tip:** An odd number of intermediate gears preserves original rotation direction; an even number reverses it.

---

## 5. Tiny Kingdom

* **Category:** Hexagonal Adjacency Strategy
* **Objective:** Place queued building tiles on a hex grid to maximize resource synergy scores.
* **Key Elements:**
  * `Tile Queue`: Displays upcoming building tiles (Farm, Mill, House, Market, Castle, Wall).
  * `Synergies`: Farm↔Mill (+bonus), House↔Market (+bonus), Castle↔Wall (+bonus).
* **Controls:**
  * Tap an open hex grid cell to place the active queued tile.
* **Win Condition:** Reach target synergy score threshold within turn limit.
* **Loss Condition:** Running out of turns or placement slots without reaching target score.
* **Beginner Tip:** Cluster Farms next to Mills and Houses next to Markets to trigger dual-synergy score multipliers.

---

## 6. Perspective

* **Category:** Optical Parallax & 3D Projection
* **Objective:** Rotate floating 3D spatial fragments until their projected silhouette aligns with the target shape.
* **Key Elements:**
  * `3D Floating Polygons`: Fragmented 3D objects.
  * `Target Silhouette`: Shadow outline target.
  * `Alignment Progress Meter`: Percentage match indicator.
* **Controls:**
  * Drag on screen to orbit camera view angle.
* **Win Condition:** Convergence alignment reaches $\ge 95\%$ match.
* **Loss Condition:** Time expires before visual alignment.
* **Beginner Tip:** Rotate smoothly in one axis at a time while observing the convergence progress meter.

---

## 7. Memory Matrix

* **Category:** Cognitive Sequence Recall
* **Objective:** Memorize highlighted grid cells during Memorandum phase and tap them accurately during Recall phase.
* **Key Elements:**
  * `Matrix Grid`: 3x3 to 6x6 grid.
  * `Memorandum Flash`: Cells illuminate in sequence or pattern for 2 seconds.
  * `Recall Canvas`: Interactive grid for player inputs.
* **Controls:**
  * Tap grid cells to select remembered positions.
* **Win Condition:** Correctly identify all flash-pattern cells without errors.
* **Loss Condition:** Tapping unhighlighted cells or missing target cells.
* **Beginner Tip:** Mentally visualize shapes or spatial patterns (e.g. "L-shape" or "diagonal line") rather than individual cell coordinates.
