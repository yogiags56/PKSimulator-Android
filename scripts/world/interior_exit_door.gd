extends Area2D

@export var interaction_distance := 110.0

var _player: CharacterBody2D
var _button: Button
var _hint: Label
var _near_door := false

func _ready() -> void:
    input_pickable = true
    collision_layer = 1
    collision_mask = 0
    input_event.connect(_on_input_event)
    _player = get_tree().get_first_node_in_group("player") as CharacterBody2D
    _build_touch_controls()
    queue_redraw()

func _process(_delta: float) -> void:
    if not is_instance_valid(_player):
        _player = get_tree().get_first_node_in_group("player") as CharacterBody2D
    _near_door = is_instance_valid(_player) and _player.global_position.distance_to(global_position) <= interaction_distance
    _button.visible = _near_door
    _hint.visible = _near_door

func _draw() -> void:
    draw_rect(Rect2(-20, -28, 40, 56), Color("#4b3023"))
    draw_rect(Rect2(-15, -23, 30, 50), Color("#9a6844"))
    draw_circle(Vector2(8, 2), 2.5, Color("#f0d18a"))
    draw_string(ThemeDB.fallback_font, Vector2(-35, -38), "KELUAR", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("#fff0c9"))

func _build_touch_controls() -> void:
    var layer := CanvasLayer.new()
    layer.layer = 36
    add_child(layer)
    _hint = Label.new()
    _hint.text = "Dekati pintu untuk keluar"
    _hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    _hint.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
    _hint.position = Vector2(-180, -120)
    _hint.custom_minimum_size = Vector2(360, 32)
    _hint.visible = false
    layer.add_child(_hint)
    _button = Button.new()
    _button.text = "KELUAR RUMAH"
    _button.focus_mode = Control.FOCUS_NONE
    _button.custom_minimum_size = Vector2(190, 58)
    _button.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
    _button.position = Vector2(-95, -78)
    _button.visible = false
    _button.pressed.connect(_try_exit)
    layer.add_child(_button)

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
    if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
        _try_exit()
    elif event is InputEventScreenTouch and event.pressed:
        _try_exit()

func _try_exit() -> void:
    if not is_instance_valid(_player):
        _player = get_tree().get_first_node_in_group("player") as CharacterBody2D
    if is_instance_valid(_player) and _player.global_position.distance_to(global_position) <= interaction_distance:
        BuildingInteriorManager.exit_interior()
