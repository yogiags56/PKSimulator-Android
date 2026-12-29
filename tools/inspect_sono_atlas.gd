@tool
extends EditorScript

## Inspect the work-outfit atlas before importing it.
## Expected source: 512x256 RGBA, arranged as 4 columns x 2 rows.
const ATLAS_PATH := "res://assets/sprites/sono/sono_work_atlas_v1.png"
const CELL_SIZE := Vector2i(128, 128)

func _run() -> void:
    if not ResourceLoader.exists(ATLAS_PATH):
        push_error("Sono atlas not found: " + ATLAS_PATH)
        return

    var texture := load(ATLAS_PATH) as Texture2D
    if texture == null:
        push_error("Sono atlas could not be loaded as Texture2D.")
        return

    var image := texture.get_image()
    if image == null or image.is_empty():
        push_error("Sono atlas image data is empty.")
        return

    if image.get_width() != CELL_SIZE.x * 4 or image.get_height() != CELL_SIZE.y * 2:
        push_error("Expected a 512x256 atlas with 128x128 cells.")
        return

    var alpha_supported := image.detect_alpha()
    print("Sono atlas: ", image.get_width(), "x", image.get_height())
    print("Alpha channel detected: ", alpha_supported)

    for row in range(2):
        for column in range(4):
            var region := Rect2i(column * CELL_SIZE.x, row * CELL_SIZE.y, CELL_SIZE.x, CELL_SIZE.y)
            var cell := image.get_region(region)
            var used := cell.get_used_rect()
            var label := "row " + str(row) + ", column " + str(column)
            if used.size == Vector2i.ZERO:
                push_warning(label + " is empty.")
                continue

            var touches_edge := used.position.x == 0 or used.position.y == 0 or used.end.x >= CELL_SIZE.x or used.end.y >= CELL_SIZE.y
            print(label, " visible bounds=", used, " touches cell edge=", touches_edge)
            if touches_edge:
                push_warning(label + " artwork touches a cell boundary; inspect for clipping or neighboring-cell bleed.")

    print("Atlas inspection complete. This is a structural check, not an artistic-quality or animation-cycle test.")
