# Sono Sprite Atlas v2 — QA Checklist

This checklist is the acceptance gate for the work-outfit atlas. It separates structural validation from visual and runtime validation.

## A. Source image
- [ ] PNG exists at `res://assets/sprites/sono/sono_work_atlas_v2.png`.
- [ ] Image is exactly 768x512 pixels.
- [ ] Grid is exactly 6 columns x 4 rows, with 128x128 cells.
- [ ] Background uses real alpha transparency, not a checkerboard or matte.
- [ ] All 24 cells contain one complete character pose.
- [ ] No labels, borders, panel backgrounds, shadows outside the sprite, or UI elements.

## B. Animation content
- [ ] Rows are ordered down, left, up, right.
- [ ] Columns 1–2 are two distinct idle frames.
- [ ] Columns 3–6 are four distinct walk frames.
- [ ] Walk frames represent a coherent repeating gait, not duplicated still poses.
- [ ] Sono's cap, beard, body proportions, clothing, and palette remain consistent.
- [ ] Feet baseline and sprite scale remain consistent across all directions.
- [ ] No limb, hat, or body pixels are clipped by a cell boundary.

## C. Godot import
- [ ] Run `tools/inspect_sono_atlas_v2.gd` and resolve empty-cell errors.
- [ ] Review all cell-edge warnings visually.
- [ ] Run `tools/build_sono_sprite_frames_v2.gd`.
- [ ] Confirm `sono_work_frames_v2.tres` is generated.
- [ ] Open `scenes/characters/sono.tscn` and assign the generated resource if needed.
- [ ] Save the scene.
- [ ] Run `tools/validate_sono_sprite_frames_v2.gd`.

## D. Runtime
- [ ] Test idle and walk in all four directions.
- [ ] Confirm animation changes correctly when starting and stopping movement.
- [ ] Confirm no procedural drawing overlaps the sprite.
- [ ] Confirm pixel edges remain crisp at the target viewport scale.
- [ ] Confirm the collision shape remains aligned with the character's feet/body.
- [ ] Test on Android, not only in the editor.

## Release gate

Do not call Sono v2 integrated or production-ready until sections A–D pass. The importer and validator scripts are scaffolding until run in Godot with the real PNG. A presentation infographic is never a substitute for the source atlas.