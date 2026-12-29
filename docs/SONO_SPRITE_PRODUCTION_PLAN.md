# Sono Sprite Production Plan

## Review decision
The user broadly approved the current Sono appearance: chubby silhouette, thick beard, blue work shirt, dark cap, and farmer identity. The visual reference remains the source of truth.

## Scope for the first playable sprite release
- Work outfit only for the first integration.
- Four directions: front, back, left, right.
- Idle: 2 frames per direction.
- Walk: 4 frames per direction.
- PNG with true alpha transparency.
- Pixel-art nearest-neighbor filtering.
- Consistent feet baseline and character scale across every frame.
- Recommended logical cell: 48x48 px only if the cleaned character fits without clipping; otherwise choose a larger fixed cell (e.g. 64x64) and document it. Never resize frames independently.

## Asset validation checklist
1. Verify the source image has actual alpha transparency, not a checkerboard or black background.
2. Crop each frame to its intended cell; do not split based only on approximate visual spacing.
3. Remove stray pixels and panel/text artifacts.
4. Ensure all frames share the same canvas dimensions and feet anchor.
5. Check front/back/left/right silhouettes and facing direction.
6. Ensure walk frames form a coherent cycle and do not simply duplicate a static pose.
7. Preview at native scale and 3x nearest-neighbor scale.
8. Import into Godot and test movement in all four directions on Android before replacing procedural fallback.

## Godot integration plan
- Keep the existing `CharacterBody2D` movement/controller logic.
- Add `AnimatedSprite2D` as a child, driven by `SpriteFrames`.
- Suggested animation names: `idle_down`, `idle_up`, `idle_left`, `idle_right`, `walk_down`, `walk_up`, `walk_left`, `walk_right`.
- Set `texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST`.
- Set animation speed around 6–8 FPS initially; tune after Android testing.
- Use `velocity` and the facing vector to choose animation; preserve the last facing direction when idle.
- Retain procedural drawing as a fallback until all eight animations are verified.

## Current status
The generated sheets are concept/reference images, not clean sprite atlases. They contain presentation panels, text, and inconsistent per-frame spacing. The eight previously extracted 96x96 candidates are preliminary crops only. They must not be treated as a finished four-frame walk cycle.

The current GitHub integration in this workflow supports text-file operations but not binary PNG uploads. Therefore no PNG asset is committed yet, and the existing procedural renderer remains active. Do not add texture preload paths or claim sprite integration until the actual PNG files exist in the repository.

## Controller preparation update
The player script now optionally detects a child node named `AnimatedSprite2D`. When a non-null `SpriteFrames` resource is assigned and the requested directional animation exists, the controller selects:
- `idle_down`, `idle_up`, `idle_left`, `idle_right`
- `walk_down`, `walk_up`, `walk_left`, `walk_right`

The last facing direction is retained while idle. If the node, resource, or requested animation is missing, the procedural renderer remains visible as a fallback. When a valid SpriteFrames resource is assigned, procedural drawing is suppressed so the two renderers do not overlap.

This is controller-side preparation only. No AnimatedSprite2D node or SpriteFrames resource has been committed, because the PNG source still needs a clean, verified import into the repository. Godot parsing and Android runtime behavior have not been tested in this environment.

## Fallback safety fix
The optional sprite controller now only suppresses procedural drawing while the AnimatedSprite2D is actually visible. If a requested directional animation is missing, the sprite node is hidden and the procedural Sono drawing remains visible. This avoids an empty player caused by an incomplete SpriteFrames resource.

## Atlas v1 technical inspection
The current work-outfit atlas file was inspected in the working environment:
- Image size: 512 × 256 pixels.
- Color mode: RGBA.
- Alpha channel: present, with fully transparent pixels and fully opaque character pixels.
- Layout: 4 columns × 2 rows, corresponding to the eight direction/pose cells.

This confirms the atlas dimensions expected by `tools/build_sono_sprite_frames.gd`. It does not establish that every cell is visually production-clean: edge halos, pixel consistency, silhouette alignment, and animation quality still need review. The walk row currently has one pose per direction, so it is a directional movement placeholder rather than a smooth walk cycle.

## Manual Godot import procedure
1. Copy the PNG to `res://assets/sprites/sono/sono_work_atlas_v1.png`.
2. Open `tools/build_sono_sprite_frames.gd` in the Godot Script Editor.
3. Run the EditorScript.
4. Confirm that `res://assets/sprites/sono/sono_work_frames.tres` is created.
5. Assign that SpriteFrames resource to a child `AnimatedSprite2D` under the Sono player node.
6. Test all four directions and confirm the procedural fallback is hidden only when a matching animation exists.

Do not treat the steps as completed until the resource is generated and the scene has been tested in Godot on Android.
