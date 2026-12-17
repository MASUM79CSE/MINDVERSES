# MINDVERSE — Game-Specific Guidance Plan

Comprehensive instructional plan for all 7 mini-games in MINDVERSE.

---

## 1. Cube Logic

* **Introduction:** Welcome to Cube Logic! A 3D spatial puzzle where energy conduits must be aligned across a rotating cube.
* **Objective:** Power all Terminal nodes by connecting them to Source generators.
* **Step-by-Step Instructions:**
  1. Drag the screen to orbit around the 3D cube structure.
  2. Tap any un-locked conduit tile to rotate it $90^\circ$ clockwise.
  3. Form an unbroken conduit link from Source to Terminals.
* **Elements & Roles:**
  * `Source Node`: Generates electric power (blue glow).
  * `Terminal Node`: Receives power to complete circuit (gold goal).
  * `Straight/Corner Tile`: Rotatable conduit channels.
  * `Locked Tile`: Fixed obstacle that cannot be rotated.
* **Controls:** Single tap to rotate tile; drag to orbit 3D view.
* **Rules & Win Conditions:** All terminals powered = WIN.
* **Beginner Tip:** Work backward from the Terminal nodes to discover the required tile orientation.

---

## 2. Bridge Master

* **Introduction:** Welcome to Bridge Master! Design load-bearing structural bridges that support crossing vehicles.
* **Objective:** Build a sturdy bridge across the ravine within the allocated budget.
* **Step-by-Step Instructions:**
  1. Select a material (Road Deck, Wood Beam, Steel Cable).
  2. Tap two joint anchors to build a structural member.
  3. Tap "Test Bridge" to release the vehicle across your span.
* **Elements & Roles:**
  * `Left/Right Anchors`: Solid ground support points.
  * `Road Deck`: Essential flat deck for vehicle wheels.
  * `Wood Beam`: Affordable strut for compression/tension.
  * `Steel Cable`: Strong tension cable for long gaps.
* **Controls:** Tap joint nodes to connect/delete; tap Test button.
* **Rules & Win Conditions:** Vehicle reaches opposite bank without bridge collapsing = WIN.
* **Beginner Tip:** Triangular truss structures distribute load much better than rectangular frames.

---

## 3. Maze Architect

* **Introduction:** Welcome to Maze Architect! Slide labyrinth path tiles to guide the traveler safely home.
* **Objective:** Connect the green Start Portal to the red Exit Gate.
* **Step-by-Step Instructions:**
  1. Inspect the scrambled path tile grid.
  2. Tap a tile adjacent to an open space to swap its position.
  3. Form an uninterrupted open path from Start to Exit.
* **Elements & Roles:**
  * `Start Portal`: Green origin node.
  * `Exit Gate`: Red/Gold destination node.
  * `Path Tiles`: Straight, Corner, and T-junction path segments.
  * `Fixed Walls`: Immutable grid obstacles.
* **Controls:** Tap adjacent movable tile to swap.
* **Rules & Win Conditions:** Unbroken path formed from Start to Exit = WIN.
* **Beginner Tip:** Focus on positioning path tiles nearest to the Exit Gate first.

---

## 4. Gear Theory

* **Introduction:** Welcome to Gear Theory! Transmit rotational power from a motor to flywheels using meshed gears.
* **Objective:** Rotate all target flywheels in their designated target directions.
* **Step-by-Step Instructions:**
  1. Drag gears from your inventory tray onto grid pins.
  2. Choose between Small (12T), Medium (24T), and Large (36T) gears.
  3. Mesh the motor gear through intermediate gears to the flywheels.
* **Elements & Roles:**
  * `Driver Motor`: Motor producing continuous rotation.
  * `Target Flywheel`: Goal gear requiring specific RPM & direction.
  * `Small / Medium / Large Gears`: Tooth ratio converters.
* **Controls:** Drag and drop gears onto grid pins; tap to resize.
* **Rules & Win Conditions:** All target flywheels spinning in required direction = WIN.
* **Beginner Tip:** Odd gear counts preserve rotation direction; even counts reverse it.

---

## 5. Tiny Kingdom

* **Introduction:** Welcome to Tiny Kingdom! Expand your settlement by placing hex tiles with strategic adjacency bonuses.
* **Objective:** Achieve the target settlement score before running out of turns.
* **Step-by-Step Instructions:**
  1. Check the active building tile in your upcoming queue.
  2. Tap an open hex grid slot to place the tile.
  3. Place matching buildings adjacent to each other for synergy multipliers.
* **Elements & Roles:**
  * `Farms & Mills`: Agricultural synergy (+score).
  * `Houses & Markets`: Commercial synergy (+score).
  * `Castles & Walls`: Defense synergy (+score).
* **Controls:** Tap an open hex slot to place tile.
* **Rules & Win Conditions:** Reaching target score within turn limit = WIN.
* **Beginner Tip:** Place Markets surrounded by multiple Houses to maximize score multipliers.

---

## 6. Perspective

* **Introduction:** Welcome to Perspective! Rotate floating 3D fragments until their shadow silhouette aligns into a target symbol.
* **Objective:** Reach $\ge 95\%$ silhouette convergence alignment.
* **Step-by-Step Instructions:**
  1. Drag your finger across the viewport to orbit the spatial fragments.
  2. Observe the convergence meter increase as fragments align.
  3. Hold steady when the target shadow matches.
* **Elements & Roles:**
  * `3D Fragments`: Floating spatial polygons.
  * `Convergence Meter`: Percentage alignment gauge.
* **Controls:** Smooth drag gestures to adjust 3D view camera angle.
* **Rules & Win Conditions:** Achieving 95%+ alignment match = WIN.
* **Beginner Tip:** Make small, deliberate drags along one axis at a time.

---

## 7. Memory Matrix

* **Introduction:** Welcome to Memory Matrix! Train your recall by memorizing flash patterns on a grid.
* **Objective:** Accurately tap all highlighted cells after the flash phase ends.
* **Step-by-Step Instructions:**
  1. Watch the grid flash pattern carefully for 2 seconds.
  2. When the cells hide, tap the exact grid positions you memorized.
* **Elements & Roles:**
  * `Memorandum Flash`: Cells illuminate briefly.
  * `Recall Canvas`: Interactive grid for player selections.
* **Controls:** Tap grid cells during recall phase.
* **Rules & Win Conditions:** Selecting all correct cells without mistakes = WIN.
* **Beginner Tip:** Group cells into visual shapes (like triangles or lines) rather than single dots.

---

## Technical Risks & Mitigation Plan

| Risk | Mitigation |
|---|---|
| **Tutorial overlay blocking game taps** | Wrap guidance overlays in dismissible/stepped modal flows with `IgnorePointer` or clean step advancement. |
| **Tutorial state lost on restart** | Store completion state in Sembast local database using `LocalStorageService` (`game_guidance_state`). |
| **Overflow on small mobile screens** | Use flexible `GlassContainer` with scrollable content & `SingleChildScrollView`. |
