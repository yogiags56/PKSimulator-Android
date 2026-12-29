@tool
extends EditorScript

## Structural inspection for the clean production v2 atlas.
## Expected layout: 6 columns x 4 rows, 128x128 cells, 768x512 total.
const ATLAS_PATH := "res://assets/sprites/sono/sono_work_atlas_v2.png"
const CELL_SIZE := Vector2i(128, 128)
const COLUMNS := 6
const ROWS := 4

func _run() -> void:
    if not ResourceLoader.exists(ATLAS_PATH):
        push_error("Sono v2 atlas not found: " + ATLAS_PATH)
        return

    var texture := load(ATLAS_PATH) as Texture2D
    if texture == null:
        push_error("Sono v2 atlas could not be loaded as Texture2D.")
        return

    var image := texture.get_image()
    if image == null or image.is_empty():
        push_error("Sono v2 atlas image data is empty.")
        return

    var expected := Vector2i(CELL_SIZE.x * COLUMNS, CELL_SIZE.y * ROWS)
    var actual := Vector2i(image.get_width(), image.get_height())
    if actual != expected:
        push_error("Expected 768x512 atlas; received " + str(actual) + ".")
        return

    print("Sono v2 atlas size: ", actual)
    print("Alpha channel detected: ", image.detect_alpha())

    var empty_cells: Array[String] = []
    var edge_cells: Array[String] = []
    for row in range(ROWS):
        for column in range(COLUMNS):
            var region := Rect2i(column * CELL_SIZE.x, row * CELL_SIZE.y, CELL_SIZE.x, CELL_SIZE.y)
            var cell := image.get_region(region)
            var used := cell.get_used_rect()
            var cell_name := "row " + str(row) + ", column " + str(column)
            if used.size == Vector2i.ZERO:
                empty_cells.append(cell_name)
                continue

            if used.position.x == 0 or used.position.y == 0 or used.end.x >= CELL_SIZE.x or used.end.y >= CELL_SIZE.y:
                edge_cells.append(cell_name)

    for item in empty_cells:
        push_error("Empty sprite cell: " + item)
    for item in edge_cells:
        push_warning("Artwork touches cell edge; inspect for clipping/bleed: " + item)

    if empty_cells.is_empty():
        print("All 24 atlas cells contain visible pixels.")
    print("Cell inspection complete. Manually review pose differences and shared foot anchors.")
