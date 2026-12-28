extends CanvasLayer

## Context panel for the currently selected rubber tree.

var selected_tree: Area2D
var title_label: Label
var status_label: Label
var progress_label: Label
var progress_bar: ProgressBar
var action_button: Button
var hint_label: Label

func _ready() -> void:
    add_to_group("rubber_tree_ui")
    _build_panel()
    hide_panel()

func _process(_delta: float) -> void:
    if is_instance_valid(selected_tree):
        _refresh_panel()

func show_tree(tree: Area2D) -> void:
    selected_tree = tree
    visible = true
    _refresh_panel()

func hide_panel() -> void:
    visible = false
    selected_tree = null

func _build_panel() -> void:
    var panel := PanelContainer.new()
    panel.set_anchors_preset(Control.PRESET_TOP_RIGHT)
    panel.position = Vector2(-330, 18)
    panel.custom_minimum_size = Vector2(310, 0)
    panel.add_theme_stylebox_override("panel", _panel_style())
    add_child(panel)

    var column := VBoxContainer.new()
    column.add_theme_constant_override("separation", 8)
    panel.add_child(column)

    title_label = Label.new()
    title_label.text = "POHON KARET"
    title_label.add_theme_font_size_override("font_size", 20)
    column.add_child(title_label)

    status_label = Label.new()
    column.add_child(status_label)

    progress_bar = ProgressBar.new()
    progress_bar.custom_minimum_size = Vector2(0, 18)
    progress_bar.show_percentage = false
    column.add_child(progress_bar)

    progress_label = Label.new()
    column.add_child(progress_label)

    hint_label = Label.new()
    hint_label.text = "Pilih pohon di kebun untuk berinteraksi."
    hint_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    column.add_child(hint_label)

    action_button = Button.new()
    action_button.custom_minimum_size = Vector2(0, 48)
    action_button.pressed.connect(_on_action_pressed)
    column.add_child(action_button)

    var close_button := Button.new()
    close_button.text = "TUTUP"
    close_button.pressed.connect(hide_panel)
    column.add_child(close_button)

func _refresh_panel() -> void:
    if not is_instance_valid(selected_tree):
        hide_panel()
        return
    title_label.text = "POHON KARET  •  LV.%d" % selected_tree.tree_level
    status_label.text = "Status: " + selected_tree.get_state_label()
    progress_bar.value = selected_tree.get_progress_ratio() * 100.0
    progress_label.text = "Progres: " + selected_tree.get_progress_text()
    match selected_tree.state:
        selected_tree.TreeState.READY_TO_TAP:
            action_button.text = "🔪 SADAP POHON"
            action_button.disabled = false
            hint_label.text = "Mulai penyadapan. Getah akan terkumpul mengikuti waktu permainan."
        selected_tree.TreeState.COLLECTING:
            action_button.text = "SEDANG MENGUMPULKAN"
            action_button.disabled = true
            hint_label.text = "Sono bisa mengerjakan pohon lain sambil menunggu."
        selected_tree.TreeState.READY_TO_HARVEST:
            action_button.text = "🪣 PANEN GETAH"
            action_button.disabled = false
            hint_label.text = "Getah sudah siap dikumpulkan."
        selected_tree.TreeState.RECOVERING:
            action_button.text = "POHON PEMULIHAN"
            action_button.disabled = true
            hint_label.text = "Pohon perlu waktu untuk pulih sebelum disadap kembali."

func _on_action_pressed() -> void:
    if not is_instance_valid(selected_tree):
        return
    if selected_tree.state == selected_tree.TreeState.READY_TO_TAP:
        selected_tree.begin_tapping()
    elif selected_tree.state == selected_tree.TreeState.READY_TO_HARVEST:
        var amount: float = selected_tree.harvest_latex()
        hint_label.text = "Panen berhasil: %.1f kg lateks. Inventaris akan dihubungkan pada milestone berikutnya." % amount
    _refresh_panel()

func _panel_style() -> StyleBoxFlat:
    var style := StyleBoxFlat.new()
    style.bg_color = Color("#26352b")
    style.border_color = Color("#e5c66d")
    style.set_border_width_all(3)
    style.set_corner_radius_all(6)
    style.content_margin_left = 12
    style.content_margin_right = 12
    style.content_margin_top = 12
    style.content_margin_bottom = 12
    return style
