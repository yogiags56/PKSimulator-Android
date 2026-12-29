extends CanvasLayer

## Context panel for the currently selected rubber tree.

var selected_tree: RubberTree
var title_label: Label
var status_label: Label
var progress_label: Label
var progress_bar: ProgressBar
var action_button: Button
var hint_label: Label
var minigame: Control

func _ready() -> void:
    add_to_group("rubber_tree_ui")
    _build_panel()
    _build_minigame()
    hide_panel()

func _process(_delta: float) -> void:
    if is_instance_valid(selected_tree):
        _refresh_panel()

func show_tree(tree: RubberTree) -> void:
    selected_tree = tree
    visible = true
    _refresh_panel()

func hide_panel() -> void:
    visible = false
    selected_tree = null

func _build_panel() -> void:
    var panel := PanelContainer.new()
    panel.set_anchors_preset(Control.PRESET_TOP_RIGHT)
    panel.position = Vector2(-330, 210)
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
    match int(selected_tree.state):
        0:
            action_button.text = "🔪 SADAP POHON"
            action_button.disabled = not LifeManager.can_work()
            hint_label.text = "Biaya 5 stamina. Lapar harus di atas 0 untuk mulai menyadap."
        1:
            action_button.text = "SEDANG MENGUMPULKAN"
            action_button.disabled = true
            hint_label.text = "Sono bisa mengerjakan pohon lain sambil menunggu."
        2:
            action_button.text = "🪣 PANEN GETAH"
            action_button.disabled = false
            hint_label.text = "Getah sudah siap dikumpulkan."
        3:
            action_button.text = "POHON PEMULIHAN"
            action_button.disabled = true
            hint_label.text = "Pohon perlu waktu untuk pulih sebelum disadap kembali."

func _on_action_pressed() -> void:
    if not is_instance_valid(selected_tree):
        return
    if int(selected_tree.state) == 0:
        if not LifeManager.spend_work_stamina(5.0):
            _refresh_panel()
            return
        minigame.start(selected_tree)
        return
    elif int(selected_tree.state) == 2:
        if not LifeManager.spend_work_stamina(2.0):
            _refresh_panel()
            return
        var harvest: Dictionary = selected_tree.harvest_latex()
        var amount := float(harvest.get("amount", 0.0))
        var quality := str(harvest.get("quality", "B"))
        var accepted := InventoryManager.add_latex(amount, quality)
        var leftover := amount - accepted
        hint_label.text = "Masuk ransel: %.2f kg (kualitas %s)." % [accepted, quality]
        if leftover > 0.0:
            hint_label.text += " Kapasitas penuh; %.2f kg belum terbawa." % leftover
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

func _build_minigame() -> void:
    var minigame_script = load("res://scripts/ui/tapping_minigame.gd")
    minigame = Control.new()
    minigame.set_script(minigame_script)
    add_child(minigame)
    minigame.finished.connect(_on_minigame_finished)

func _on_minigame_finished(success: bool, grade: String) -> void:
    minigame.close_minigame()
    if success:
        hint_label.text = "Penyadapan berhasil! Kualitas sayatan: " + grade
    else:
        hint_label.text = "Sayatan belum tepat. Pohon belum disadap."
    _refresh_panel()
