# Sono — Approved Character Visual Reference

## Approval
The user approved the second, chubbier Sono concept sheet as the canonical visual direction for the player character. The first, slimmer concept is superseded.

## Canonical appearance
- Indonesian male rubber farmer, age 26 in the character concept.
- Very chubby / plus-size build with a large, round belly and broad torso.
- Full cheeks and a visible double chin.
- Thick beard and moustache.
- Dark cap, blue shirt, dark trousers, and sturdy dark footwear.
- Short, broad silhouette; proportions must remain recognizable from front, back, left, and right.
- Friendly, approachable expression and humble rural-worker presentation.

## Sprite production requirements
- Camera: 2D top-down game perspective.
- Produce separate transparent sprite frames, not a flattened concept poster.
- Four-direction idle and walk animations are required for the first playable sprite set.
- Work/tapping and interaction animations follow after movement is validated.
- Keep body width, belly silhouette, beard, cap, and clothing palette consistent across directions and frames.
- Ensure the sprite's feet / ground contact point is consistent across frames.
- Use a consistent pixel scale and nearest-neighbor import settings.
- Avoid stretching or shrinking the character between animation frames.

## Visual approval boundary
The approved image is a character-design reference only. It is not yet a production-ready sprite sheet: individual frame dimensions, transparent backgrounds, grid alignment, and animation timing still need to be prepared and tested in Godot.

## Home and sleep outfits (approved)
Sono must not wear his cap while indoors at home or when sleeping.

### Relaxing at home
Two approved casual variants:
1. Sleeveless undershirt (singlet) with shorts, no cap.
2. Shirtless with shorts, no cap.

Both variants retain Sono's established chubby body proportions, black hair, thick beard and moustache. Keep the design modest and suitable for a cozy life-simulation game.

### Sleeping
- No cap.
- Use simple sleepwear / relaxed home clothing; the approved shirtless-with-shorts or singlet-with-shorts look can be used for the at-home sleep sequence.
- Do not show the outdoor farmer cap outfit in bed or sleep animations.

### Outfit state rules
- Outdoor / plantation work: canonical cap, blue shirt, dark trousers and boots.
- Relaxing at home: one of the two approved casual variants, no cap.
- Sleeping: no cap; use the home/sleep outfit.

## Home outfit visual development
A supplementary visual concept sheet has been created for the approved home/sleep clothing rules. It explores:
- Outdoor farmer outfit with cap and blue shirt.
- Home singlet with shorts, no cap.
- Shirtless home outfit with shorts, no cap.
- Sleep outfit with no cap.
- Home activities such as sitting, eating, drinking, reclining, entering bed, sleeping, and waking.

This supplementary sheet is a visual reference only. It is not a production-ready sprite atlas. The implementation must use clean individual transparent frames, consistent frame bounds, and validated animation timing.

## Sprite atlas concept — v1 (visual review)
A new visual atlas concept has been generated to guide the production sprite work. It covers:
- Work outfit, singlet outfit, shirtless home outfit, and sleep outfit.
- Four-direction standing references.
- Walk, idle, rubber-tapping, interaction, and sitting pose concepts.
- Shower, changing clothes, eating, and sleep activity concepts.
- Facial expression references.

Important: the generated atlas is an illustrated reference sheet with labels and grouped panels. It is NOT yet a clean, transparent, uniform-grid sprite sheet and has NOT been imported into Godot. Production extraction/redrawing must create individual frame images with exact dimensions, transparent backgrounds, consistent pivots, and verified directional alignment before integration.

## User review — 8-frame work outfit draft
The user confirmed that the extracted Sono appearance is broadly acceptable. The review set contains eight 96×96 PNG frame candidates:
- Idle: front, left, back, right.
- Walk: front, left, back, right.

These are review/extraction candidates derived from the generated image, not hand-cleaned production pixel art. Before enabling them in the game, inspect and correct cell edges, transparent pixels, consistent foot anchors, scale, and directional consistency. The full walk cycle still needs additional distinct frames; one pose per direction is only a minimal motion preview, not a smooth four-frame walk cycle.

Current repository limitation: the GitHub file actions available in this workflow support UTF-8 text files, not binary PNG uploads. Therefore the PNG candidates have not been committed to the repository, and the existing procedural player renderer remains active. Do not reference missing texture paths or switch off the fallback renderer until the PNG assets are actually present.
