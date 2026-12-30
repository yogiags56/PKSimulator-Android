extends Area2D

@export_file("*.tscn") var interior_scene_path: String
@export var interior_spawn := Vector2(480, 390)
@export var interaction_distance := 118.0

var _player: CharacterBody2D
var _enter_button: Button
var _hint: Label
var _control_layer: CanvasLayer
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
    _near_door = not BuildingInteriorManager.is_inside_building() and is_instance_valid(_player) and _player.global_position.distance_to(global_position) <= interaction_distance
    if _control_layer != null:
        _control_layer.visible = not BuildingInteriorManager.is_inside_building()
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
    _control_layer = CanvasLayer.new()
    _control_layer.layer = 35
    _control_layer.add_to_group("building_entrance_controls")
    add_child(_control_layer)
    _hint = Label.new()
    _hint.text = "Dekati pintu, lalu tekan MASUK"
    _hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    _hint.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
    _hint.position = Vector2(-180, -120)
    _hint.custom_minimum_size = Vector2(360, 32)
    _hint.visible = false
    _control_layer.add_child(_hint)
    _enter_button = Button.new()
    _enter_button.text = "MASUK RUMAH"
    _enter_button.focus_mode = Control.FOCUS_NONE
    _enter_button.custom_minimum_size = Vector2(190, 58)
    _enter_button.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
    _enter_button.position = Vector2(-95, -78)
    _enter_button.visible = false
    _enter_button.pressed.connect(_try_enter)
    _control_layer.add_child(_enter_button)

func _input(event: InputEvent) -> void:
    if not _near_door:
        return
    if event.is_action_pressed("ui_accept"):
        _try_enter()
        get_viewport().set_input_as_handled()

func _try_enter() -> void:
    if not is_instance_valid(_player):
        _player = get_tree().get_first_node_in_group("player") as CharacterBody2D
    var world := get_parent() as Node2D
    if _player == null or world == null:
        push_warning("Pintu rumah: pemain atau dunia luar tidak ditemukan.")
        return
    if _player.global_position.distance_to(global_position) > interaction_distance:
        return
    if BuildingInteriorManager.enter_interior(interior_scene_path, world, _player, interior_spawn):
        _control_layer.visible = false
        _enter_button.visible = false
        _hint.visible = false
    else:
        push_warning("Pintu rumah gagal membuka interior: " + interior_scene_path)
