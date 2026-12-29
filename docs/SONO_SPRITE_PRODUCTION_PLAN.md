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

## Expanded animation and outfit concept review
A broader visual concept sheet has been generated for planning the remaining character states. It illustrates four outfits (work, singlet, shirtless, sleep), four directions, idle and walk-cycle ideas, showering, rubber tapping, sitting, eating, sleeping/waking, interaction, outfit changing, and facial expressions.

This concept sheet is for visual planning only. It contains panel backgrounds, labels, decorative graphics, and a gameplay mockup; it is not a directly importable sprite atlas. The listed 64x64 frame specification in the concept image is not accepted as a verified asset specification. The production pipeline must use measured cell dimensions from clean source art and export isolated transparent PNG frames.

## Next production batch
Prioritize the work outfit:
- Four directional idle animations, 2 distinct frames each.
- Four directional walk animations, 4 distinct frames each.
- Four-direction consistency and a shared feet baseline.
- No labels, checkerboard matte, panel borders, shadows outside the sprite, or mockup pixels in the exported PNGs.

Only after the work outfit is clean and tested should the other three outfit sets be produced. Activity animations (shower, rubber tapping, eating, sleeping) should be separate animation sets, not mixed into the directional locomotion atlas.

## Latest visual exploration — work outfit animation sheet
A new expanded concept image explores a fuller work-outfit animation set. It is explicitly classified as a visual reference, not an importable atlas: it contains labels, panels, checkerboard presentation, and multiple unrelated action groups. Do not slice it automatically or claim its stated frame count/64px cell size as verified.

The existing importer remains tied to the measured 512x256, 4x2 atlas v1 and 128x128 cells. A production walk cycle requires separate, clean source frames with consistent foot anchors. The expanded concept does not replace that source.

## Scene integration scaffold added
`scenes/characters/sono.tscn` now contains a child `AnimatedSprite2D` node named exactly `AnimatedSprite2D`. It is initially hidden and has no SpriteFrames resource assigned, so the existing procedural player remains the visible fallback. The controller was adjusted so a hidden sprite node can become active after a valid SpriteFrames resource is assigned; previously the visibility check could prevent activation.

This is only a scene slot, not completed sprite integration. The scene still has no PNG or SpriteFrames resource. The importer still expects the separate 512x256 / 128x128 atlas v1, and that PNG has not been committed. Do not use the expanded 104-frame concept sheet as an atlas.

## Importer validation improvement
The EditorScript now inspects the loaded image data and warns if the atlas has no alpha channel, in addition to checking the expected 512x256 dimensions. It still creates eight one-frame directional animation entries. The walk entries must be considered temporary directional poses until a true multi-frame cycle is authored.

## Current integration gate
The AnimatedSprite2D node exists in the Sono scene, but no SpriteFrames resource is assigned because the matching atlas PNG is not yet present in the repository. The atlas v1 file currently available in the conversation workspace is 512x256 RGBA, but its transparency and cell artwork still require visual QA; its presence in the workspace is not the same as being committed to GitHub. Do not report in-game sprite integration as complete until the PNG and generated resource are in the repository and the Godot scene has been opened and tested.

## SpriteFrames validation tool
Added `tools/validate_sono_sprite_frames.gd`. Run it after the importer to check that the generated resource exists, is a SpriteFrames resource, and contains all eight required directional animation names with at least one frame each. This is a structural check only; it does not prove visual quality, smooth animation, or Android runtime correctness.

## Atlas v1 alpha inspection
The available atlas file is 512x256 RGBA and contains transparent pixels around the character art. The actual file is still in the conversation workspace and has not been committed to the repository. It therefore cannot yet be loaded by the importer from the project path. No in-game result is claimed.

## Walk-cycle concept v2 review
A new visual reference explores a four-frame walk cycle for each of the four directions, plus two idle frames per direction. It is a planning image only, not a source atlas. The displayed metadata in the concept is internally inconsistent (it mentions an 8-column grid while also claiming 512x256 and 128x128 cells), so none of those printed dimensions or frame counts are accepted as verified technical facts.

Production requirements remain:
- Measure the actual source image dimensions.
- Choose one consistent cell size and a grid that mathematically fits the image.
- Export isolated PNG frames with real transparency.
- Ensure the four walk poses differ meaningfully (contact, passing, opposite contact, passing) and preserve a shared foot baseline.
- Verify all directions at native pixel scale before updating the importer.

The existing importer is still for atlas v1 (512x256, 4x2, 128x128) and must not be pointed at this concept v2 image.

## Atlas v2 importer and validator scaffold
Added `tools/build_sono_sprite_frames_v2.gd` for a future clean atlas with a measured 6-column x 4-row layout, 128x128 cells (768x512 total). Per direction row, columns 0-1 are idle frames and columns 2-5 are walk frames. The importer creates four idle animations with two frames each and four walk animations with four frames each, then attempts to assign the resource to the open Sono scene.

Added `tools/validate_sono_sprite_frames_v2.gd` to require exactly 2 idle frames and 4 walk frames for each of the four directions.

Important: this is a target format for a future production atlas, not a claim that such a PNG currently exists. The generated concept sheet's printed dimensions are inconsistent and must not be used as input. The v2 importer will fail safely until a clean 768x512 transparent PNG is actually placed at the required project path. Neither script has been run in Godot in this workflow.

## Atlas v2 inspection tool
Added `tools/inspect_sono_atlas_v2.gd`. It checks the expected 768x512 dimensions, scans all 24 cells for empty content, and warns when artwork touches a cell boundary. These checks are structural only; manual review is still required to confirm that walk frames are genuinely different, that directions are consistent, and that the feet share a stable baseline.

The new v2 concept illustration remains a presentation reference and must not be copied into the atlas path as-is. It includes labels, UI panels, preview rows, and potentially inconsistent pixel-grid artwork. A clean transparent atlas still needs to be produced separately.

## Latest v2 presentation review
A new production-status infographic was generated to communicate the intended 24-frame v2 design and the import workflow. It is a presentation graphic, not a clean sprite atlas. It includes UI panels, captions, preview imagery, and repository mockups, so it must not be sliced or placed at the atlas input path.

No new PNG atlas has been committed by this update. The v2 importer still requires a separately authored, clean transparent 768x512 image with exact 6x4 cells. The actual frame poses must be distinct and visually reviewed; a concept illustration showing repeated or approximate poses is not evidence of a completed walk cycle.
