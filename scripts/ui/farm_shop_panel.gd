extends CanvasLayer

var panel: PanelContainer
var balance_label: Label
var status_label: Label
var rows: VBoxContainer
const IDS := ["knife", "bucket", "backpack", "boots", "warehouse"]

func _ready() -> void:
    add_to_group("farm_shop_ui")
    _build_ui()
    EconomyManager.money_changed.connect(_refresh)
    UpgradeManager.upgrades_changed.connect(_refresh)
    hide()

func open_shop() -> void:
    show()
    _refresh()

func _build_ui() -> void:
    panel = PanelContainer.new()
    panel.set_anchors_preset(Control.PRESET_CENTER)
    panel.position = Vector2(-250, -245)
    panel.custom_minimum_size = Vector2(500, 490)
    add_child(panel)
    var column := VBoxContainer.new()
    column.add_theme_constant_override("separation", 8)
    panel.add_child(column)
    var title := Label.new()
    title.text = "TOKO PERALATAN KEBUN"
    title.add_theme_font_size_override("font_size", 22)
    column.add_child(title)
    balance_label = Label.new()
    column.add_child(balance_label)
    rows = VBoxContainer.new()
    rows.add_theme_constant_override("separation", 6)
    column.add_child(rows)
    status_label = Label.new()
    status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    column.add_child(status_label)
    var close := Button.new()
    close.text = "TUTUP"
    close.pressed.connect(hide)
    column.add_child(close)

func _refresh(_value: Variant = null) -> void:
    if not is_instance_valid(rows):
        return
    balance_label.text = "Uang Sono: Rp %s" % _format_money(EconomyManager.balance)
    for child in rows.get_children():
        child.queue_free()
    var food_row := HBoxContainer.new()
    var food_info := Label.new()
    food_info.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    food_info.text = "Makanan Kucing (+5)\\nPersediaan: %d" % PetManager.food_stock
    food_row.add_child(food_info)
    var food_buy := Button.new()
    food_buy.text = "Beli Rp 1.500"
    food_buy.disabled = EconomyManager.balance < 1500
    food_buy.pressed.connect(_buy_cat_food)
    food_row.add_child(food_buy)
    rows.add_child(food_row)
    for upgrade_id in IDS:
        var definition: Dictionary = UpgradeManager.DEFINITIONS[upgrade_id]
        var level := UpgradeManager.get_level(upgrade_id)
        var cost := UpgradeManager.get_cost(upgrade_id)
        var row := HBoxContainer.new()
        var info := Label.new()
        info.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        info.text = "%s  Lv.%d\n%s" % [definition["name"], level, definition["description"]]
        info.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
        row.add_child(info)
        var buy := Button.new()
        buy.custom_minimum_size = Vector2(130, 48)
        buy.text = "MAX" if cost < 0 else "Beli Rp " + _format_money(cost)
        buy.disabled = cost < 0 or EconomyManager.balance < cost
        buy.pressed.connect(_buy.bind(upgrade_id))
        row.add_child(buy)
        rows.add_child(row)

func _buy(upgrade_id: String) -> void:
    UpgradeManager.buy(upgrade_id)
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

func _buy_cat_food() -> void:
    PetManager.buy_food()
    _refresh()
