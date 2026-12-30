extends Area2D
signal shower_interacted
@export var interaction_distance := 105.0
var _player: CharacterBody2D
var _button: Button
func _ready() -> void:
    input_pickable = true
    _player = get_tree().get_first_node_in_group("player") as CharacterBody2D
    var layer := CanvasLayer.new()
    layer.layer = 36
    add_child(layer)
    _button = Button.new()
    _button.text = "MANDI"
    _button.custom_minimum_size = Vector2(150, 54)
    _button.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
    _button.position = Vector2(-75, -78)
    _button.visible = false
    _button.pressed.connect(func(): shower_interacted.emit())
    layer.add_child(_button)
    queue_redraw()
func _process(_delta: float) -> void:
    if not is_instance_valid(_player):
        _player = get_tree().get_first_node_in_group("player") as CharacterBody2D
    _button.visible = is_instance_valid(_player) and _player.global_position.distance_to(global_position) <= interaction_distance
func _draw() -> void:
    draw_rect(Rect2(-20, -18, 40, 44), Color("#7aa9b8"))
    draw_rect(Rect2(-14, -12, 28, 32), Color("#b8d9dc"))
    draw_rect(Rect2(-7, -25, 14, 8), Color("#647f88"))
    draw_string(ThemeDB.fallback_font, Vector2(-27, 39), "KAMAR MANDI", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#fff0c9"))
