extends CanvasLayer

var status_panel: PanelContainer
var clock_label: Label
var stamina_label: Label
var hunger_label: Label
var meal_label: Label
var bath_label: Label
var eat_button: Button
var notice_label: Label

func _ready() -> void:
    layer = 20
    _build_ui()
    GameClock.time_changed.connect(_refresh)
    LifeManager.stamina_changed.connect(_on_stamina_changed)
    LifeManager.hunger_changed.connect(_on_hunger_changed)
    LifeManager.life_message.connect(_on_life_message)
    LifeManager.rested.connect(_on_rested)
    _refresh(GameClock.get_hour(), GameClock.get_minute(), GameClock.day)
    _refresh_life()
    _connect_player_bath_status()
    _refresh_bath_status()

func _connect_player_bath_status() -> void:
    var player := get_tree().get_first_node_in_group("player")
    if player != null and player.has_signal("bath_status_changed"):
        var callback := Callable(self, "_on_bath_status_changed")
        if not player.is_connected("bath_status_changed", callback):
            player.connect("bath_status_changed", callback)

func _on_bath_status_changed(_is_bathed: bool) -> void:
    _refresh_bath_status()

func _refresh_bath_status() -> void:
    if bath_label == null:
        return
    var player := get_tree().get_first_node_in_group("player")
    if player == null or not player.has_method("take_shower"):
        bath_label.text = "Mandi: —"
        return
    bath_label.text = "Mandi: sudah" if player.has_bathed else "Mandi: belum"

func _build_ui() -> void:
    status_panel = PanelContainer.new()
    status_panel.name = "LifeStatusPanel"
    status_panel.set_anchors_preset(Control.PRESET_TOP_RIGHT)
    status_panel.offset_left = -252.0
    status_panel.offset_top = 12.0
    status_panel.offset_right = -12.0
    status_panel.offset_bottom = 196.0
    status_panel.custom_minimum_size = Vector2(240, 0)
    status_panel.mouse_filter = Control.MOUSE_FILTER_STOP
    add_child(status_panel)

    var column := VBoxContainer.new()
    column.add_theme_constant_override("separation", 5)
    status_panel.add_child(column)

    var title := Label.new()
    title.text = "STATUS SONO"
    title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    title.add_theme_font_size_override("font_size", 16)
    column.add_child(title)

    clock_label = Label.new()
    clock_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    column.add_child(clock_label)

    var divider := HSeparator.new()
    column.add_child(divider)

    var stats := GridContainer.new()
    stats.columns = 2
    stats.add_theme_constant_override("h_separation", 12)
    stats.add_theme_constant_override("v_separation", 3)
    column.add_child(stats)

    stamina_label = Label.new()
    stats.add_child(stamina_label)
    hunger_label = Label.new()
    stats.add_child(hunger_label)
    meal_label = Label.new()
    stats.add_child(meal_label)
    bath_label = Label.new()
    stats.add_child(bath_label)

    eat_button = Button.new()
    eat_button.text = "Makan nasi bungkus"
    eat_button.custom_minimum_size = Vector2(0, 34)
    eat_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    eat_button.pressed.connect(_eat_meal)
    column.add_child(eat_button)

    var actions := HBoxContainer.new()
    actions.add_theme_constant_override("separation", 6)
    column.add_child(actions)

    var save_button := Button.new()
    save_button.text = "Simpan"
    save_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    save_button.pressed.connect(_save)
    actions.add_child(save_button)

    var load_button := Button.new()
    load_button.text = "Muat"
    load_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    load_button.pressed.connect(_load)
    actions.add_child(load_button)

    notice_label = Label.new()
    notice_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    notice_label.custom_minimum_size = Vector2(0, 28)
    notice_label.add_theme_font_size_override("font_size", 11)
    column.add_child(notice_label)

func _refresh(hour: int, minute: int, day: int) -> void:
    clock_label.text = "Hari %d   •   %02d:%02d" % [day, hour, minute]

func _refresh_life() -> void:
    stamina_label.text = "Stamina: " + LifeManager.get_stamina_text()
    hunger_label.text = "Lapar: " + LifeManager.get_hunger_text()
    meal_label.text = "Bekal: %d" % LifeManager.meal_stock
    if eat_button != null:
        eat_button.disabled = LifeManager.meal_stock <= 0 or (LifeManager.hunger >= LifeManager.max_hunger and LifeManager.stamina >= LifeManager.max_stamina)

func _on_stamina_changed(_current: float, _maximum: float) -> void:
    _refresh_life()

func _on_hunger_changed(_current: float, _maximum: float) -> void:
    _refresh_life()

func _on_life_message(message: String) -> void:
    notice_label.text = message
    _refresh_life()

func _eat_meal() -> void:
    LifeManager.eat_meal()

func _save() -> void:
    var success := SaveManager.save_game()
    notice_label.text = "Permainan tersimpan." if success else "Gagal menyimpan."

func _on_rested() -> void:
    notice_label.text = "Sono beristirahat. Hari baru dimulai!"
    SaveManager.save_game()

func _load() -> void:
    var success := SaveManager.load_game()
    notice_label.text = "Save berhasil dimuat." if success else "Belum ada save yang bisa dimuat."
    _refresh_life()
