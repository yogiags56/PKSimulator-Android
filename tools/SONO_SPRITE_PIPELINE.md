# Sono Sprite Pipeline

This guide documents the current, deliberately conservative workflow for the Sono work-outfit atlas.

## Required input

Place the atlas at:

`res://assets/sprites/sono/sono_work_atlas_v1.png`

Current importer contract:
- PNG texture, 512x256 pixels.
- 4 columns x 2 rows.
- Each cell is 128x128 pixels.
- Row 1: idle down, left, up, right.
- Row 2: walk down, left, up, right.
- Transparent background is strongly recommended.

Do not substitute the expanded presentation/concept sheet. It contains labels, panel graphics, and unrelated action illustrations and is not compatible with this importer.

## Run in Godot

1. Create the folders `assets/sprites/sono` if they do not exist.
2. Copy the clean atlas PNG to the exact path above.
3. Open the project in Godot 4.
4. Open `tools/inspect_sono_atlas.gd` in the Script Editor and run it.
5. Resolve any empty-cell or cell-edge warnings before proceeding.
6. Open `tools/build_sono_sprite_frames.gd` and run it.
7. Confirm that `assets/sprites/sono/sono_work_frames.tres` is generated.
8. Open the Sono scene and confirm the importer assigned the resource to `AnimatedSprite2D`. Save the scene if the editor marks it modified.
9. Run `tools/validate_sono_sprite_frames.gd`.
10. Confirm the validator reports eight animations and 24 frames with the expected FPS, looping, AtlasTexture type, and 128x128 regions.
11. Run the game and test movement in all four directions.

## Current limitations

- The atlas currently contains one pose per direction for both idle and walk. The walk animation is therefore a directional placeholder, not a real multi-frame cycle.
- The three EditorScripts have not yet been executed in Godot in this workflow.
- The PNG atlas is not currently committed to the repository. The user must place it at the required path before running the pipeline.
- The AnimatedSprite2D scene node exists, but SpriteFrames is not yet assigned in the committed scene.
- Android runtime validation remains pending.

## Acceptance criteria

Do not mark sprite integration complete until:
- The actual PNG exists at the required project path.
- Inspector reports the expected 512x256 layout and no clipping/empty-cell issues.
- SpriteFrames resource is generated and validator passes.
- The AnimatedSprite2D displays correctly in the running scene.
- All four facing directions work and the old procedural drawing does not overlap.
- Android test confirms no unexpected scaling, filtering, or rendering issue.

## Next asset task

Create a clean, genuine multi-frame walk cycle for each direction with consistent character scale and feet baseline. Add additional frames to the atlas and update the importer only after the exact new grid is measured and documented.

## Additional execution notes
- The inspector's cell-edge warning is advisory: it flags art touching the 128x128 boundary, which may indicate clipping or bleed but must be judged from the actual cell image.
- The importer assigns the generated resource only when the currently edited scene contains the expected AnimatedSprite2D node. Open `scenes/characters/sono.tscn` first and save it after assignment.
- A structural validator passing means only that eight animation names exist and each contains at least one frame. It does not certify that the walk animation is smooth.

## Current deliverable: cleaned v2 atlas

A cleaned 768x512 RGBA atlas has been exported as `sono_work_atlas_v2.png`, with 24 cells of 128x128 pixels. It is provided separately as a downloadable build artifact in the conversation, not committed to GitHub by this change.

To use it in this repository, copy the downloaded PNG to `assets/sprites/sono/sono_work_atlas_v2.png`, then run `inspect_sono_atlas_v2.gd`, `build_sono_sprite_frames_v2.gd`, and `validate_sono_sprite_frames_v2.gd` in that order.

Art QA remains necessary: the generated source has some ground-shadow pixels and minor edge artifacts, and the walk poses are AI-generated approximations. Review the frames in Godot before treating them as final production art. The PNG is structurally compatible with the v2 importer, but this workflow has not executed Godot or tested Android playback.

## v2 is now the active work-outfit target

Use the v2 path for the current 24-frame atlas:

`res://assets/sprites/sono/sono_work_atlas_v2.png`

1. Copy the downloaded v2 atlas to the path above.
2. Run `tools/inspect_sono_atlas_v2.gd`.
3. Run `tools/build_sono_sprite_frames_v2.gd`.
4. Run `tools/validate_sono_sprite_frames_v2.gd`.
5. The Sono controller now checks for `res://assets/sprites/sono/sono_work_frames_v2.tres` at startup and loads it automatically when present. If absent, the procedural fallback remains active.
6. Test the game in Godot, then on Android.

The v2 atlas is the 768x512, 6x4 layout (128x128 cells): two idle frames and four walk frames per direction. This is a generated first-pass art asset. Review frame-to-frame motion, transparent edges, and directional consistency before treating it as final art. The atlas itself is still not committed to the GitHub repository in this update.


### v2 validator coverage

The v2 validator checks more than animation names and frame counts. For each of the eight animations it checks:
- exact frame count (2 idle / 4 walk);
- animation speed (2 FPS idle / 8 FPS walk);
- looping enabled;
- every frame is an AtlasTexture with a non-null atlas and a 128x128 region.

A passing result is still a structural check only. It does not judge whether the poses are visually distinct, whether the walk cycle looks natural, or whether the sprite renders correctly on Android. Run the script in Godot after the PNG has been copied into the project; it has not been executed in this repository workflow.
