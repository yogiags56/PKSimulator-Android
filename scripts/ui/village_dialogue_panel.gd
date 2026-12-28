extends CanvasLayer

var panel: PanelContainer
var name_label: Label
var dialogue_label: Label
var lines: Array[String] = []
var line_index := 0

func _ready() -> void:
    add_to_group("village_dialogue_ui")
    _build_ui()
    hide()

func _build_ui() -> void:
    panel = PanelContainer.new()
    panel.set_anchors_preset(Control.PRESET_CENTER)
    panel.position = Vector2(-210, 105)
    panel.custom_minimum_size = Vector2(420, 145)
    add_child(panel)
    var column := VBoxContainer.new()
    panel.add_child(column)
    name_label = Label.new()
    name_label.add_theme_font_size_override("font_size", 18)
    column.add_child(name_label)
    dialogue_label = Label.new()
    dialogue_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    dialogue_label.custom_minimum_size = Vector2(390, 55)
    column.add_child(dialogue_label)
    var row := HBoxContainer.new()
    column.add_child(row)
    var next := Button.new()
    next.text = "LANJUT"
    next.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    next.pressed.connect(_next_line)
    row.add_child(next)
    var close := Button.new()
    close.text = "TUTUP"
    close.pressed.connect(hide)
    row.add_child(close)

func open_dialogue(npc_name: String, dialogue_lines: Array[String]) -> void:
    lines = dialogue_lines
    line_index = 0
    name_label.text = npc_name
    _show_current_line()
    show()

func _next_line() -> void:
    if line_index + 1 >= lines.size():
        hide()
        return
    line_index += 1
    _show_current_line()

func _show_current_line() -> void:
    if lines.is_empty():
        dialogue_label.text = "..."
    else:
        dialogue_label.text = lines[line_index]
