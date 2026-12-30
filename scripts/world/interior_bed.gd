extends Area2D
@export var interaction_distance := 110.0
var _player: CharacterBody2D
var _button: Button
func _ready() -> void:
    input_pickable = true
    _player = get_tree().get_first_node_in_group("player") as CharacterBody2D
    var layer := CanvasLayer.new()
    layer.layer = 36
    add_child(layer)
    _button = Button.new()
    _button.text = "ISTIRAHAT"
    _button.custom_minimum_size = Vector2(160, 54)
    _button.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
    _button.position = Vector2(-80, -78)
    _button.visible = false
    _button.pressed.connect(_rest)
    layer.add_child(_button)
    queue_redraw()
func _process(_delta: float) -> void:
    if not is_instance_valid(_player):
        _player = get_tree().get_first_node_in_group("player") as CharacterBody2D
    _button.visible = is_instance_valid(_player) and _player.global_position.distance_to(global_position) <= interaction_distance
func _draw() -> void:
    draw_rect(Rect2(-92, -42, 184, 90), Color("#70452f"))
    draw_rect(Rect2(-82, -32, 164, 70), Color("#d9c8a5"))
    draw_rect(Rect2(-82, -32, 164, 20), Color("#8fa8b9"))
    draw_string(ThemeDB.fallback_font, Vector2(-42, 68), "TEMPAT TIDUR", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color("#493426"))
func _rest() -> void:
    if not is_instance_valid(_player):
        return
    var previous_outfit: int = _player.get_outfit()
    _player.set_outfit(3)
    LifeManager.rest_at_home()
    _player.set_outfit(previous_outfit)
