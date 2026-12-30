extends Area2D

@export_file("*.tscn") var interior_scene_path: String
@export var interior_spawn := Vector2(480, 390)
@export var interaction_distance := 92.0

func _ready() -> void:
    input_event.connect(_on_input_event)
    queue_redraw()

func _draw() -> void:
    draw_rect(Rect2(-20, -28, 40, 56), Color("#4b3023"))
    draw_rect(Rect2(-15, -23, 30, 50), Color("#9a6844"))
    draw_circle(Vector2(8, 2), 2.5, Color("#f0d18a"))
    draw_string(ThemeDB.fallback_font, Vector2(-45, -38), "MASUK", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("#fff0c9"))

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
    var pressed := (event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed) or (event is InputEventScreenTouch and event.pressed)
    if not pressed:
        return
    var player := get_tree().get_first_node_in_group("player") as CharacterBody2D
    var world := get_parent() as Node2D
    if player == null or world == null or player.global_position.distance_to(global_position) > interaction_distance:
        return
    BuildingInteriorManager.enter_interior(interior_scene_path, world, player, interior_spawn)
