@tool
extends EditorScript

## Atlas v2 layout:
## 6 columns x 4 rows, each cell 128x128 (768x512 total).
## Columns: idle_1, idle_2, walk_1, walk_2, walk_3, walk_4.
## Rows: down, left, up, right.
##
## The PNG must be placed at ATLAS_PATH before running this script.

const ATLAS_PATH := "res://assets/sprites/sono/sono_work_atlas_v2.png"
const OUTPUT_PATH := "res://assets/sprites/sono/sono_work_frames_v2.tres"
const CELL_SIZE := Vector2i(128, 128)
const COLUMNS := 6
const ROWS := 4
const DIRECTIONS := ["down", "left", "up", "right"]

func _run() -> void:
    if not ResourceLoader.exists(ATLAS_PATH):
        push_error("Sono v2 atlas not found: " + ATLAS_PATH)
        return

    var texture := load(ATLAS_PATH) as Texture2D
    if texture == null:
        push_error("Could not load Sono v2 atlas as Texture2D.")
        return

    var expected_size := Vector2i(CELL_SIZE.x * COLUMNS, CELL_SIZE.y * ROWS)
    if Vector2i(texture.get_width(), texture.get_height()) != expected_size:
        push_error("Sono v2 atlas must be exactly 768x512 pixels (6 columns x 4 rows).")
        return

    var image := texture.get_image()
    if image == null or image.is_empty():
        push_error("Sono v2 atlas image data is empty.")
        return
    if not image.detect_alpha():
        push_warning("Sono v2 atlas has no alpha channel. Verify the background is truly transparent.")

    var frames := SpriteFrames.new()
    if frames.has_animation("default"):
        frames.remove_animation("default")

    for row in range(ROWS):
        var direction: String = DIRECTIONS[row]
        var idle_name := "idle_" + direction
        frames.add_animation(idle_name)
        frames.set_animation_speed(idle_name, 2.0)
        frames.set_animation_loop(idle_name, true)

        for column in range(2):
            frames.add_frame(idle_name, _make_frame(texture, column, row))

        var walk_name := "walk_" + direction
        frames.add_animation(walk_name)
        frames.set_animation_speed(walk_name, 8.0)
        frames.set_animation_loop(walk_name, true)

        for column in range(2, 6):
            frames.add_frame(walk_name, _make_frame(texture, column, row))

    var error := ResourceSaver.save(frames, OUTPUT_PATH)
    if error != OK:
        push_error("Failed to save Sono v2 SpriteFrames. Error: " + str(error))
        return

    print("Sono v2 SpriteFrames saved: " + OUTPUT_PATH)
    print("Created 4 idle animations (2 frames each) and 4 walk animations (4 frames each).")

    var edited_root := EditorInterface.get_edited_scene_root()
    if edited_root == null:
        push_warning("Open scenes/characters/sono.tscn to assign the resource automatically.")
        return

    var sprite_node := edited_root.get_node_or_null("AnimatedSprite2D") as AnimatedSprite2D
    if sprite_node == null:
        sprite_node = edited_root.get_node_or_null("Sono/AnimatedSprite2D") as AnimatedSprite2D
    if sprite_node == null:
        push_warning("AnimatedSprite2D not found in the open scene. Assign SpriteFrames manually.")
        return

    sprite_node.sprite_frames = frames
    sprite_node.visible = true
    print("Assigned v2 SpriteFrames to " + str(sprite_node.get_path()) + ". Save the scene.")

func _make_frame(texture: Texture2D, column: int, row: int) -> AtlasTexture:
    var frame := AtlasTexture.new()
    frame.atlas = texture
    frame.region = Rect2(
        Vector2(column * CELL_SIZE.x, row * CELL_SIZE.y),
        Vector2(CELL_SIZE.x, CELL_SIZE.y)
    )
    return frame
