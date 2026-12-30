extends Area2D

@export_file("*.tscn") var interior_scene_path: String
@export var interior_spawn := Vector2(480, 390)
@export var interaction_distance := 118.0

var _player: CharacterBody2D
var _enter_button: Button
var _hint: Label
var _near_door := false

func _ready() -> void:
    input_pickable = true
    collision_layer = 1
    collision_mask = 0
    _player = get_tree().get_first_node_in_group("player") as CharacterBody2D
    _build_touch_controls()
    queue_redraw()

func _process(_delta: float) -> void:
    if not is_instance_valid(_player):
        _player = get_tree().get_first_node_in_group("player") as CharacterBody2D
    _near_door = is_instance_valid(_player) and _player.global_position.distance_to(global_position) <= interaction_distance
    if _enter_button != null:
        _enter_button.visible = _near_door
    if _hint != null:
        _hint.visible = _near_door

func _draw() -> void:
    draw_rect(Rect2(-20, -28, 40, 56), Color("#4b3023"))
    draw_rect(Rect2(-15, -23, 30, 50), Color("#9a6844"))
    draw_circle(Vector2(8, 2), 2.5, Color("#f0d18a"))
    draw_string(ThemeDB.fallback_font, Vector2(-45, -38), "PINTU", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("#fff0c9"))

func _build_touch_controls() -> void:
    var layer := CanvasLayer.new()
    layer.layer = 35
    add_child(layer)
    _hint = Label.new()
    _hint.text = "Dekati pintu, lalu tekan MASUK"
    _hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    _hint.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
    _hint.position = Vector2(-180, -120)
    _hint.custom_minimum_size = Vector2(360, 32)
    _hint.visible = false
    layer.add_child(_hint)

    _enter_button = Button.new()
    _enter_button.text = "MASUK RUMAH"
    _enter_button.focus_mode = Control.FOCUS_NONE
    _enter_button.custom_minimum_size = Vector2(190, 58)
    _enter_button.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
    _enter_button.position = Vector2(-95, -78)
    _enter_button.visible = false
    _enter_button.pressed.connect(_try_enter)
    layer.add_child(_enter_button)

func _input(event: InputEvent) -> void:
    if not _near_door:
        return
    if event.is_action_pressed("ui_accept"):
        _try_enter()
        get_viewport().set_input_as_handled()
        return
    var screen_position := Vector2.ZERO
    var is_tap := false
    if event is InputEventScreenTouch and event.pressed:
        screen_position = event.position
        is_tap = true
    elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
        screen_position = event.position
        is_tap = true
    if not is_tap:
        return
    var local_position := get_global_transform_with_canvas().affine_inverse() * screen_position
    if local_position.length() <= 76.0:
        _try_enter()
        get_viewport().set_input_as_handled()

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
    if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
        _try_enter()
    elif event is InputEventScreenTouch and event.pressed:
        _try_enter()

func _try_enter() -> void:
    if not is_instance_valid(_player):
        _player = get_tree().get_first_node_in_group("player") as CharacterBody2D
    var world := get_parent() as Node2D
    if _player == null or world == null:
        push_warning("Pintu rumah: pemain atau dunia luar tidak ditemukan.")
        return
    if _player.global_position.distance_to(global_position) > interaction_distance:
        return
    var entered := BuildingInteriorManager.enter_interior(interior_scene_path, world, _player, interior_spawn)
    if not entered:
        push_warning("Pintu rumah gagal membuka interior: " + interior_scene_path)
