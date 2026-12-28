extends Control

var panel: PanelContainer
var backpack_label: Label
var storage_label: Label
var status_label: Label
var amount_input: SpinBox
var item_id := "fresh_latex_b"
var to_storage_button: Button
var to_bag_button: Button

func _ready() -> void:
    set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    mouse_filter = Control.MOUSE_FILTER_STOP
    _build_ui()
    InventoryManager.inventory_changed.connect(_refresh)
    hide()

func open_inventory() -> void:
    show()
    _refresh()

func _build_ui() -> void:
    panel = PanelContainer.new()
    panel.set_anchors_preset(Control.PRESET_CENTER)
    panel.set_anchors_preset(Control.PRESET_CENTER)
    panel.position = Vector2(-230, -190)
    panel.custom_minimum_size = Vector2(460, 380)
    add_child(panel)
    var column := VBoxContainer.new()
    column.add_theme_constant_override("separation", 10)
    panel.add_child(column)

    var title := Label.new()
    title.text = "INVENTARIS & GUDANG"
    title.add_theme_font_size_override("font_size", 22)
    column.add_child(title)

    backpack_label = Label.new()
    backpack_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    column.add_child(backpack_label)
    storage_label = Label.new()
    storage_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    column.add_child(storage_label)

    var amount_title := Label.new()
    amount_title.text = "Jumlah lateks yang dipindahkan (kg)"
    column.add_child(amount_title)
    amount_input = SpinBox.new()
    amount_input.min_value = 0.01
    amount_input.max_value = 500.0
    amount_input.step = 0.1
    amount_input.value = 1.0
    column.add_child(amount_input)

    to_storage_button = Button.new()
    to_storage_button.text = "SIMPAN KE GUDANG"
    to_storage_button.pressed.connect(_move_to_storage)
    column.add_child(to_storage_button)
    to_bag_button = Button.new()
    to_bag_button.text = "AMBIL DARI GUDANG"
    to_bag_button.pressed.connect(_move_to_backpack)
    column.add_child(to_bag_button)

    status_label = Label.new()
    column.add_child(status_label)
    var close := Button.new()
    close.text = "TUTUP"
    close.pressed.connect(hide)
    column.add_child(close)

func _refresh() -> void:
    backpack_label.text = "🧺 Ransel: %.2f / %.2f kg\n%s" % [InventoryManager.get_backpack_weight(), InventoryManager.backpack_capacity_kg, InventoryManager.get_items_summary(InventoryManager.backpack)]
    storage_label.text = "🏚️ Gudang: %.2f / %.2f kg\n%s" % [InventoryManager.get_storage_weight(), InventoryManager.storage_capacity_kg, InventoryManager.get_items_summary(InventoryManager.storage)]
    to_storage_button.disabled = InventoryManager._find_item(InventoryManager.backpack, item_id) == -1
    to_bag_button.disabled = InventoryManager._find_item(InventoryManager.storage, item_id) == -1

func _move_to_storage() -> void:
    var moved := InventoryManager.transfer_to_storage(item_id, amount_input.value)
    status_label.text = "Berhasil disimpan: %.2f kg." % moved
    _refresh()

func _move_to_backpack() -> void:
    var moved := InventoryManager.transfer_to_backpack(item_id, amount_input.value)
    status_label.text = "Berhasil diambil: %.2f kg." % moved
    _refresh()
