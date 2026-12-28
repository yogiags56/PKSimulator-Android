extends CanvasLayer

var balance_label: Label
var status_label: Label
var buy_rice_button: Button
var buy_tea_button: Button

func _ready() -> void:
    add_to_group("village_warung_ui")
    _build_ui()
    EconomyManager.money_changed.connect(_refresh)
    hide()

func _build_ui() -> void:
    var panel := PanelContainer.new()
    panel.set_anchors_preset(Control.PRESET_CENTER)
    panel.position = Vector2(-190, -150)
    panel.custom_minimum_size = Vector2(380, 300)
    add_child(panel)
    var column := VBoxContainer.new()
    column.add_theme_constant_override("separation", 10)
    panel.add_child(column)
    var title := Label.new()
    title.text = "WARUNG DESA"
    title.add_theme_font_size_override("font_size", 22)
    column.add_child(title)
    balance_label = Label.new()
    column.add_child(balance_label)
    buy_rice_button = Button.new()
    buy_rice_button.text = "Nasi bungkus — Rp 2.500 (+25 stamina)"
    buy_rice_button.pressed.connect(_buy_rice)
    column.add_child(buy_rice_button)
    buy_tea_button = Button.new()
    buy_tea_button.text = "Teh manis — Rp 1.000 (+10 stamina)"
    buy_tea_button.pressed.connect(_buy_tea)
    column.add_child(buy_tea_button)
    status_label = Label.new()
    status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    column.add_child(status_label)
    var close := Button.new()
    close.text = "TUTUP"
    close.pressed.connect(hide)
    column.add_child(close)

func open_shop() -> void:
    status_label.text = "Selamat datang! Silakan pilih dagangan."
    _refresh()
    show()

func _refresh(_value: Variant = null) -> void:
    balance_label.text = "Uang Sono: Rp %s" % _format_money(EconomyManager.balance)
    buy_rice_button.disabled = EconomyManager.balance < 2500 or LifeManager.stamina >= LifeManager.max_stamina
    buy_tea_button.disabled = EconomyManager.balance < 1000 or LifeManager.stamina >= LifeManager.max_stamina

func _buy_rice() -> void:
    if EconomyManager.debit(2500):
        LifeManager.set_stamina(LifeManager.stamina + 25.0)
        status_label.text = "Sono makan nasi bungkus. Stamina bertambah 25."
    _refresh()

func _buy_tea() -> void:
    if EconomyManager.debit(1000):
        LifeManager.set_stamina(LifeManager.stamina + 10.0)
        status_label.text = "Sono minum teh manis. Stamina bertambah 10."
    _refresh()

func _format_money(value: int) -> String:
    var raw := str(value)
    var result := ""
    var count := 0
    for i in range(raw.length() - 1, -1, -1):
        result = raw.substr(i, 1) + result
        count += 1
        if count % 3 == 0 and i > 0:
            result = "." + result
    return result
