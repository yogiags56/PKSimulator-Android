extends Area2D

@export var interaction_distance := 100.0

func _ready() -> void:
    input_event.connect(_on_input_event)
    queue_redraw()

func _draw() -> void:
    draw_rect(Rect2(-92, -42, 184, 90), Color("#70452f"))
    draw_rect(Rect2(-82, -32, 164, 70), Color("#d9c8a5"))
    draw_rect(Rect2(-82, -32, 164, 20), Color("#8fa8b9"))
    draw_string(ThemeDB.fallback_font, Vector2(-42, 68), "TEMPAT TIDUR", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color("#493426"))

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
    var pressed := (event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed) or (event is InputEventScreenTouch and event.pressed)
    if not pressed:
        return
    var player := get_tree().get_first_node_in_group("player") as CharacterBody2D
    if player == null or player.global_position.distance_to(global_position) > interaction_distance:
        return
    var previous_outfit: int = player.get_outfit()
    player.set_outfit(3)
    LifeManager.rest_at_home()
    player.set_outfit(previous_outfit)
