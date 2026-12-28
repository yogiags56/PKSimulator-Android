extends Node2D

## Temporary test plantation. Art will be replaced by production tiles and sprites.

const WORLD_SIZE := Vector2(1600, 1000)
const GRASS_A := Color("#527a3c")
const GRASS_B := Color("#608847")
const PATH := Color("#b99a67")
const TREE_TRUNK := Color("#765033")
const LEAF_DARK := Color("#245b35")
const LEAF_LIGHT := Color("#397d42")

func _ready() -> void:
    _create_world_bounds()
    queue_redraw()

func _draw() -> void:
    for y in range(0, int(WORLD_SIZE.y), 32):
        for x in range(0, int(WORLD_SIZE.x), 32):
            var tint: Color = GRASS_A if ((x / 32 + y / 32) % 2 == 0) else GRASS_B
            draw_rect(Rect2(x, y, 31, 31), tint)

    # Main dirt path and a small clearing near Sono's starting point.
    draw_rect(Rect2(0, 770, WORLD_SIZE.x, 150), PATH)
    draw_rect(Rect2(690, 400, 220, 370), PATH)

    # Rubber trees arranged in rows with room for the player to walk between them.
    var tree_positions: Array[Vector2] = [
        Vector2(180, 180), Vector2(390, 180), Vector2(600, 180), Vector2(1010, 180), Vector2(1220, 180), Vector2(1430, 180),
        Vector2(180, 420), Vector2(390, 420), Vector2(600, 420), Vector2(1010, 420), Vector2(1220, 420), Vector2(1430, 420),
        Vector2(180, 650), Vector2(390, 650), Vector2(600, 650), Vector2(1010, 650), Vector2(1220, 650), Vector2(1430, 650)
    ]
    for tree_position in tree_positions:
        _draw_rubber_tree(tree_position)

    # Simple wooden shed at the edge of the clearing.
    draw_rect(Rect2(735, 485, 130, 90), Color("#704a2d"))
    draw_rect(Rect2(720, 470, 160, 24), Color("#4c3223"))
    draw_rect(Rect2(785, 525, 30, 50), Color("#35251d"))
    draw_string(ThemeDB.fallback_font, Vector2(735, 458), "GUDANG KEBUN", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color("#fff0c9"))

func _draw_rubber_tree(pos: Vector2) -> void:
    # Canopy is drawn first; trunk and tapping bowl sit below it.
    draw_rect(Rect2(pos.x - 28, pos.y - 72, 56, 36), LEAF_DARK)
    draw_rect(Rect2(pos.x - 20, pos.y - 88, 40, 28), LEAF_LIGHT)
    draw_rect(Rect2(pos.x - 9, pos.y - 98, 18, 18), Color("#4a9148"))
    draw_rect(Rect2(pos.x - 7, pos.y - 40, 14, 52), TREE_TRUNK)
    draw_rect(Rect2(pos.x + 9, pos.y - 4, 12, 9), Color("#d9d1b3"))
    draw_rect(Rect2(pos.x + 11, pos.y - 2, 8, 5), Color("#eee8d5"))

func _create_world_bounds() -> void:
    _add_wall(Vector2(WORLD_SIZE.x / 2.0, -16), Vector2(WORLD_SIZE.x, 32))
    _add_wall(Vector2(WORLD_SIZE.x / 2.0, WORLD_SIZE.y + 16), Vector2(WORLD_SIZE.x, 32))
    _add_wall(Vector2(-16, WORLD_SIZE.y / 2.0), Vector2(32, WORLD_SIZE.y))
    _add_wall(Vector2(WORLD_SIZE.x + 16, WORLD_SIZE.y / 2.0), Vector2(32, WORLD_SIZE.y))

func _add_wall(wall_position: Vector2, wall_size: Vector2) -> void:
    var body := StaticBody2D.new()
    var collision := CollisionShape2D.new()
    var shape := RectangleShape2D.new()
    shape.size = wall_size
    collision.shape = shape
    body.position = wall_position
    body.add_child(collision)
    add_child(body)
