@tool
extends EditorScript

## Run from the Godot Script Editor with the work-outfit atlas placed at:
## res://assets/sprites/sono/sono_work_atlas_v1.png
##
## The current atlas has one pose per direction for idle and walk. This creates
## directional animation entries as an integration scaffold; walk will look like
## a pose switch, not a smooth cycle, until additional frames are added.

const ATLAS_PATH := "res://assets/sprites/sono/sono_work_atlas_v1.png"
const OUTPUT_PATH := "res://assets/sprites/sono/sono_work_frames.tres"
const FRAME_SIZE := Vector2i(128, 128)

func _run() -> void:
    if not ResourceLoader.exists(ATLAS_PATH):
        push_error("Sono atlas not found: " + ATLAS_PATH)
        return

    var texture := load(ATLAS_PATH) as Texture2D
    if texture == null:
        push_error("Could not load Sono atlas as Texture2D.")
        return

    if texture.get_width() != FRAME_SIZE.x * 4 or texture.get_height() != FRAME_SIZE.y * 2:
        push_error("Sono atlas must be exactly 512x256 pixels (4 columns x 2 rows).")
        return

    var frames := SpriteFrames.new()
    if frames.has_animation("default"):
        frames.remove_animation("default")

    var animation_cells := {
        "idle_down": Vector2i(0, 0),
        "idle_left": Vector2i(1, 0),
        "idle_up": Vector2i(2, 0),
        "idle_right": Vector2i(3, 0),
        "walk_down": Vector2i(0, 1),
        "walk_left": Vector2i(1, 1),
        "walk_up": Vector2i(2, 1),
        "walk_right": Vector2i(3, 1),
    }

    for animation_name in animation_cells:
        frames.add_animation(animation_name)
        frames.set_animation_speed(animation_name, 1.0 if animation_name.begins_with("idle_") else 6.0)
        frames.set_animation_loop(animation_name, animation_name.begins_with("walk_"))

        var cell: Vector2i = animation_cells[animation_name]
        var atlas_frame := AtlasTexture.new()
        atlas_frame.atlas = texture
        atlas_frame.region = Rect2(
            Vector2(cell.x * FRAME_SIZE.x, cell.y * FRAME_SIZE.y),
            Vector2(FRAME_SIZE.x, FRAME_SIZE.y)
        )
        frames.add_frame(animation_name, atlas_frame)

    var error := ResourceSaver.save(frames, OUTPUT_PATH)
    if error != OK:
        push_error("Failed to save Sono SpriteFrames resource. Error: " + str(error))
        return

    print("Sono SpriteFrames scaffold saved: " + OUTPUT_PATH)
    print("Note: one frame per animation direction; add real walk-cycle frames before calling it production-ready.")
