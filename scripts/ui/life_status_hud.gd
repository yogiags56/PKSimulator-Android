extends CanvasLayer

var status_panel: PanelContainer
var clock_label: Label
var stamina_label: Label
var sleep_button: Button
var notice_label: Label

func _ready() -> void:
    _build_ui()
    GameClock.time_changed.connect(_refresh)
    LifeManager.stamina_changed.connect(_on_stamina_changed)
    LifeManager.rested.connect(_on_rested)
    _refresh(GameClock.get_hour(), GameClock.get_minute(), GameClock.day)

func _build_ui() -> void:
    status_panel = PanelContainer.new()
    status_panel.set_anchors_preset(Control.PRESET_TOP_RIGHT)
    status_panel.position = Vector2(-220, 14)
    status_panel.custom_minimum_size = Vector2(205, 100)
    add_child(status_panel)
    var column := VBoxContainer.new()
    status_panel.add_child(column)
    clock_label = Label.new()
    column.add_child(clock_label)
    stamina_label = Label.new()
    column.add_child(stamina_label)
    sleep_button = Button.new()
    sleep_button.text = "SIMPAN PERMAINAN"
    sleep_button.pressed.connect(_save)
    column.add_child(sleep_button)
    notice_label = Label.new()
    column.add_child(notice_label)
    var load_button := Button.new()
    load_button.text = "MUAT SAVE"
    load_button.pressed.connect(_load)
    column.add_child(load_button)

func _refresh(hour: int, minute: int, day: int) -> void:
    clock_label.text = "Hari %d  •  %02d:%02d" % [day, hour, minute]
    stamina_label.text = "Stamina: " + LifeManager.get_stamina_text()

func _on_stamina_changed(current: float, maximum: float) -> void:
    stamina_label.text = "Stamina: %d / %d" % [roundi(current), roundi(maximum)]

func _save() -> void:
    var success := SaveManager.save_game()
    notice_label.text = "Permainan tersimpan." if success else "Gagal menyimpan."

func _on_rested() -> void:
    notice_label.text = "Sono beristirahat. Hari baru dimulai!"
    SaveManager.save_game()

func _load() -> void:
    var success := SaveManager.load_game()
    notice_label.text = "Save berhasil dimuat." if success else "Belum ada save yang bisa dimuat."
