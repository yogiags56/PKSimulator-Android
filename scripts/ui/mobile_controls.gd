extends CanvasLayer

## Touch D-pad. Buttons synthesize the same InputMap actions as keyboard controls.

const BUTTON_SIZE := Vector2(62, 62)
const TEXT_COLOR := Color("#f3e7c5")

func _ready() -> void:
    _make_button("▲", "move_up", Vector2(88, -190))
    _make_button("◀", "move_left", Vector2(22, -126))
    _make_button("▼", "move_down", Vector2(88, -126))
    _make_button("▶", "move_right", Vector2(154, -126))

func _make_button(label: String, action: String, offset: Vector2) -> void:
    var button := Button.new()
    button.text = label
    button.focus_mode = Control.FOCUS_NONE
    button.custom_minimum_size = BUTTON_SIZE
    button.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
    button.position = offset
    button.add_theme_font_size_override("font_size", 24)
    button.add_theme_color_override("font_color", TEXT_COLOR)
    button.add_theme_stylebox_override("normal", _button_style(Color("#26352b")))
    button.add_theme_stylebox_override("pressed", _button_style(Color("#526b43")))
    button.button_down.connect(func(): Input.action_press(action))
    button.button_up.connect(func(): Input.action_release(action))
    add_child(button)

func _button_style(color: Color) -> StyleBoxFlat:
    var style := StyleBoxFlat.new()
    style.bg_color = color
    style.border_color = Color("#a4b878")
    style.set_border_width_all(3)
    style.set_corner_radius_all(8)
    return style
