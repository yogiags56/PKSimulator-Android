extends Area2D
signal wardrobe_interacted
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
    _button.text = "BUKA LEMARI"
    _button.custom_minimum_size = Vector2(160, 54)
    _button.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
    _button.position = Vector2(-80, -78)
    _button.visible = false
    _button.pressed.connect(func(): wardrobe_interacted.emit())
    layer.add_child(_button)
    queue_redraw()
func _process(_delta: float) -> void:
    if not is_instance_valid(_player):
        _player = get_tree().get_first_node_in_group("player") as CharacterBody2D
    _button.visible = is_instance_valid(_player) and _player.global_position.distance_to(global_position) <= interaction_distance
func _draw() -> void:
    draw_rect(Rect2(-24, -30, 48, 60), Color("#805638"))
    draw_rect(Rect2(-18, -24, 36, 48), Color("#bd9567"))
    draw_rect(Rect2(-3, -24, 3, 48), Color("#805638"))
    draw_circle(Vector2(11, 0), 2.5, Color("#f2d28c"))
    draw_string(ThemeDB.fallback_font, Vector2(-30, 44), "LEMARI", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("#fff0c9"))
