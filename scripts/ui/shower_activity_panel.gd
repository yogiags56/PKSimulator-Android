extends CanvasLayer

## Simple staged shower interaction. Sprite animation hooks can be added once
## the supplied shower sheet has been separated into clean frame assets.

const STEPS := [
    {"title": "MENGAMBIL AIR", "description": "Sono mengambil air dari bak penampungan dengan gayung."},
    {"title": "MENGGUYUR BADAN", "description": "Sono mengguyur badan hingga basah."},
    {"title": "KERAMAS", "description": "Sono membasahi dan mencuci rambutnya."},
    {"title": "SABUNAN", "description": "Sono membersihkan badan dengan sabun."},
    {"title": "MEMBILAS", "description": "Sono membilas sabun dari badan dan wajah."},
    {"title": "MENGERINGKAN BADAN", "description": "Sono mengeringkan badan dengan handuk."}
]

var _player: Node
var _panel: PanelContainer
var _step_label: Label
var _description_label: Label
var _progress: ProgressBar
var _action_button: Button

func _ready() -> void:
    add_to_group("shower_activity_ui")
    layer = 30
    _build_ui()
    hide()

func open_for_player(player: Node) -> void:
    if not is_instance_valid(player):
        return
    _player = player
    _show_step(0)
    show()

func _build_ui() -> void:
    _panel = PanelContainer.new()
    _panel.set_anchors_preset(Control.PRESET_CENTER)
    _panel.position = Vector2(-190, -145)
    _panel.custom_minimum_size = Vector2(380, 290)
    add_child(_panel)

    var column := VBoxContainer.new()
    column.add_theme_constant_override("separation", 12)
    _panel.add_child(column)

    var heading := Label.new()
    heading.text = "RUTINITAS MANDI SONO"
    heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    heading.add_theme_font_size_override("font_size", 20)
    column.add_child(heading)

    _step_label = Label.new()
    _step_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    _step_label.add_theme_font_size_override("font_size", 17)
    column.add_child(_step_label)

    _description_label = Label.new()
    _description_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    _description_label.custom_minimum_size = Vector2(0, 64)
    column.add_child(_description_label)

    _progress = ProgressBar.new()
    _progress.max_value = STEPS.size()
    _progress.show_percentage = false
    column.add_child(_progress)

    _action_button = Button.new()
    _action_button.custom_minimum_size = Vector2(0, 48)
    _action_button.pressed.connect(_advance)
    column.add_child(_action_button)

    var close_button := Button.new()
    close_button.text = "BATAL / TUTUP"
    close_button.pressed.connect(hide)
    column.add_child(close_button)

func _show_step(index: int) -> void:
    _progress.value = index
    if index >= STEPS.size():
        _step_label.text = "MANDI SELESAI"
        _description_label.text = "Sono sudah bersih dan siap memilih pakaian."
        _action_button.text = "SELESAI"
        return
    var step: Dictionary = STEPS[index]
    _step_label.text = "%d/%d  •  %s" % [index + 1, STEPS.size(), str(step.title)]
    _description_label.text = str(step.description)
    _action_button.text = "LANJUT"

func _advance() -> void:
    if not is_instance_valid(_player):
        hide()
        return
    var next_index := int(_progress.value) + 1
    if next_index >= STEPS.size():
        _player.take_shower()
        _show_step(STEPS.size())
        _action_button.pressed.disconnect(_advance)
        _action_button.pressed.connect(hide)
        return
    _show_step(next_index)
