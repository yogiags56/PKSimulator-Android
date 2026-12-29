extends CanvasLayer

var panel: PanelContainer
var balance_label: Label
var price_label: Label
var quality_select: OptionButton
var quantity_input: SpinBox
var preview_label: Label
var status_label: Label

func _ready() -> void:
    _build_ui()
    EconomyManager.money_changed.connect(_refresh)
    EconomyManager.market_changed.connect(_refresh)
    InventoryManager.inventory_changed.connect(_refresh)
    hide()

func open_market() -> void:
    show()
    _refresh()

func _build_ui() -> void:
    panel = PanelContainer.new()
    panel.set_anchors_preset(Control.PRESET_CENTER)
    panel.position = Vector2(-245, -220)
    panel.custom_minimum_size = Vector2(490, 440)
    add_child(panel)
    var column := VBoxContainer.new()
    column.add_theme_constant_override("separation", 8)
    panel.add_child(column)

    var title := Label.new()
    title.text = "PENGEPUL KARET — PAK NUR"
    title.add_theme_font_size_override("font_size", 21)
    column.add_child(title)

    balance_label = Label.new()
    column.add_child(balance_label)
    price_label = Label.new()
    column.add_child(price_label)

    var quality_label := Label.new()
    quality_label.text = "Pilih kualitas lateks"
    column.add_child(quality_label)
    quality_select = OptionButton.new()
    for quality in ["S", "A", "B", "C"]:
        quality_select.add_item("Kualitas " + quality)
    quality_select.select(2)
    quality_select.item_selected.connect(_refresh)
    column.add_child(quality_select)

    var quantity_label := Label.new()
    quantity_label.text = "Jumlah dijual (kg)"
    column.add_child(quantity_label)
    quantity_input = SpinBox.new()
    quantity_input.min_value = 0.1
    quantity_input.max_value = 500.0
    quantity_input.step = 0.1
    quantity_input.value = 1.0
    quantity_input.value_changed.connect(_refresh)
    column.add_child(quantity_input)

    preview_label = Label.new()
    column.add_child(preview_label)
    var sell := Button.new()
    sell.text = "JUAL LATEKS"
    sell.custom_minimum_size = Vector2(0, 48)
    sell.pressed.connect(_sell)
    column.add_child(sell)

    status_label = Label.new()
    column.add_child(status_label)
    var close := Button.new()
    close.text = "TUTUP"
    close.pressed.connect(hide)
    column.add_child(close)

func _selected_quality() -> String:
    return ["S", "A", "B", "C"][quality_select.selected]

func _refresh(_value: Variant = null) -> void:
    if not is_instance_valid(balance_label):
        return
    var quality := _selected_quality()
    var unit_price := EconomyManager.get_unit_price(quality)
    var quantity := quantity_input.value
    var available := InventoryManager.get_total_latex_quantity(quality)
    balance_label.text = "Uang Sono: Rp %s" % _format_money(EconomyManager.balance)
    price_label.text = "Harga pasar hari %d: Rp %s/kg" % [EconomyManager.market_day, _format_money(unit_price)]
    var sellable := minf(quantity, available)
    preview_label.text = "Persediaan: %.2f kg\nAkan dijual: %.2f kg\nPerkiraan pendapatan: Rp %s" % [available, sellable, _format_money(int(round(sellable * unit_price)))]
    preview_label.text += "\nKualitas %s — bonus harga %.0f%%" % [quality, EconomyManager.get_quality_multiplier(quality) * 100.0]

func _sell() -> void:
    var quality := _selected_quality()
    var quantity := quantity_input.value
    var available := InventoryManager.get_total_latex_quantity(quality)\n    var requested := minf(quantity, available)\n    var removed := InventoryManager.remove_latex(quality, requested)
    if removed <= 0.0:
        status_label.text = "Stok kualitas ini tidak tersedia."
        return
    var revenue := int(round(removed * EconomyManager.get_unit_price(quality)))
    EconomyManager.credit(revenue)
    status_label.text = "Terjual %.2f kg. Sono menerima Rp %s." % [removed, _format_money(revenue)]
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
