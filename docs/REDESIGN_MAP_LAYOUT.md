# Starting Area Map Layout — v1

## Purpose
Define a buildable first area for the visual redesign. This is a layout specification, not an implemented map.

## Camera and scale
- Perspective: 2D top-down.
- Target orientation: Android landscape.
- Suggested initial world bounds: 1920 × 1280 world units, subject to camera and tile-size validation.
- Suggested base tile: 16 × 16 pixels or 32 × 32 pixels. Choose one production scale after a phone readability test; do not mix scales casually.
- Use tile layers for ground, paths, water, and overlays. Use separate scenes/sprites for interactive objects.

## Spatial zones
1. **Sono's home yard — south-central**
   - Home building, bed interaction, small porch, yard, storage props, and cat resting area.
   - Keep a clear walking approach to the entrance.
2. **Main village path — central spine**
   - A broad dirt path connects the home yard to the warehouse and the village edge.
   - Add narrower branching paths to plantation rows.
3. **Rubber plantation block A — west and northwest**
   - Organized but natural-looking rubber-tree rows.
   - Leave walkable lanes between rows.
   - Each tree remains an individual interactive object with its own state.
4. **Warehouse — north-central**
   - Storage and plantation work hub.
   - Clear interaction space in front of the door.
5. **Warung and village clearing — east**
   - Warung, seating, signs, and room for NPCs to move.
   - Keep this area connected to the central path.
6. **Natural boundary — north/east edge**
   - Tree line, stream, small bridge, and rocks may frame the playable area.
   - Water and dense vegetation are boundaries, not confusing walkable ground.

## Navigation rules
- Main destinations should be reachable without narrow bottlenecks.
- Preserve at least one clear route from home to plantation, warehouse, and warung.
- Interactive objects need an approach position that does not overlap UI or collision blockers.
- Avoid placing important props directly under the player's spawn point.
- Use Y-sort for player, NPCs, pets, and world props that need top-down depth.

## First-slice implementation order
1. Establish terrain and dirt-path tile layers.
2. Build the home yard and central path.
3. Place a small rubber-tree block with walkable rows.
4. Add warehouse and interaction approach.
5. Add warung clearing and NPC approach.
6. Add stream/bridge only after navigation and collision are stable.
7. Test camera framing, touch controls, and readability on the user's Android phone.

## Existing prototype compatibility
The current test plantation uses a 1600 × 1000 procedural checkerboard map with placeholder structures. Do not treat its current positions as final production layout. Reposition or replace scene instances only after checking their scripts, collision, save data, and interaction dependencies.
