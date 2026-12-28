# Visual Redesign Direction — v1

## Status
Approved direction: detailed pixel art inspired by cozy farming/life-simulation games, with a strict 2D top-down camera. This is the visual direction for the redesign, not a claim that production art has been implemented.

## Art direction
- Detailed, readable pixel art with consistent pixel scale and crisp nearest-neighbor rendering.
- Top-down 2D perspective. Buildings, trees, props, fences, and characters must share the same camera convention.
- Warm, earthy rural palette: layered greens, soil browns, timber, muted roof colors, and restrained bright accents.
- Indonesian rubber-plantation village identity. Avoid generic fantasy-farm decoration as the dominant visual language.
- Clear silhouettes and value contrast so objects remain readable on a phone screen.
- Avoid procedural checkerboard ground as the finished terrain presentation.

## World identity
The world should feel like a lived-in rubber-farming village:
- Sono's home and yard are the player's personal hub.
- Rubber plantation blocks are the main work area, with visible tapping cuts and collection cups as recognizable props.
- The plantation warehouse supports storage and selling workflows.
- The village warung and villagers provide daily-life interactions.
- Small environmental details (fences, drainage, plants, wood piles, paths, signs, water edges) add place and scale without cluttering navigation.

## Character and animation rules
- Sono needs a distinctive, readable silhouette and consistent four-direction movement.
- NPCs use the same sprite scale and directional conventions.
- Cats remain recognizable as individual companion characters.
- Minimum movement set: idle and walk in four directions. Work, interact, eat, and rest animations can follow.
- Keep collision footprints smaller than the visible sprite where appropriate; sort actors by Y position for top-down depth.

## Mobile presentation
- Design for landscape Android first, while keeping UI safe areas and aspect ratios in mind.
- Touch controls must not obscure important interaction targets.
- HUD should be compact and visually coherent with the game world.
- Use readable text and sufficiently large touch targets.
- Keep UI panels separate from world art and gameplay logic.

## Production constraints
- Prefer reusable terrain tiles and modular props over a single painted background.
- Establish one tile size and sprite scale before producing a large asset set.
- Keep source art separate from runtime scenes where practical.
- Do not use generated concept art as a flattened game background; rebuild its visual language as individual tiles, sprites, and objects.
- Existing systems (clock, weather, economy, life needs, save/load, rubber trees, warung, NPCs, and pet cat) should be audited and reused where sound, not blindly discarded.

## Acceptance criteria for the first visual slice
1. A walkable top-down area with coherent terrain transitions and no checkerboard placeholder ground.
2. A consistent player sprite with four-direction idle/walk animation.
3. Home, rubber trees, warehouse, and paths represented by modular pixel-art assets.
4. Correct depth ordering and collision around buildings and trees.
5. A playable Android landscape layout with unobstructed controls.
6. No claim of completion until imported and tested in Godot on Android.
