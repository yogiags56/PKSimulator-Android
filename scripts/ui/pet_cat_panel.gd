extends CanvasLayer

var panel: PanelContainer
var hunger_label: Label
var affection_label: Label
var food_label: Label
var message_label: Label

func _ready() -> void:
    add_to_group("pet_cat_ui")
    _build_ui()
    PetManager.pet_stats_changed.connect(_refresh)
    PetManager.pet_message.connect(_show_message)
    hide()

func open_pet_menu() -> void:
    show()
    _refresh(PetManager.hunger, PetManager.affection)

func _build_ui() -> void:
    panel = PanelContainer.new()
    panel.set_anchors_preset(Control.PRESET_CENTER)
    panel.position = Vector2(-170, -140)
    panel.custom_minimum_size = Vector2(340, 280)
    add_child(panel)
    var column := VBoxContainer.new()
    panel.add_child(column)
    var title := Label.new()
    title.text = "KUCING PELIHARAAN"
    title.add_theme_font_size_override("font_size", 20)
    column.add_child(title)
    hunger_label = Label.new()
    column.add_child(hunger_label)
    affection_label = Label.new()
    column.add_child(affection_label)
    food_label = Label.new()
    column.add_child(food_label)
    var feed := Button.new()
    feed.text = "BERI MAKAN"
    feed.pressed.connect(_feed)
    column.add_child(feed)
    var pet := Button.new()
    pet.text = "ELUS KUCING"
    pet.pressed.connect(_pet)
    column.add_child(pet)
    message_label = Label.new()
    message_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    column.add_child(message_label)
    var close := Button.new()
    close.text = "TUTUP"
    close.pressed.connect(hide)
    column.add_child(close)

func _refresh(hunger: float, affection: int) -> void:
    hunger_label.text = "Kenyang: %d%%" % roundi(hunger)
    affection_label.text = "Kedekatan: %d / 100" % affection
    food_label.text = "Persediaan makanan: %d" % PetManager.food_stock

func _feed() -> void:
    PetManager.feed_cat()
    _refresh(PetManager.hunger, PetManager.affection)

func _pet() -> void:
    PetManager.pet_cat()
    _refresh(PetManager.hunger, PetManager.affection)

func _show_message(message: String) -> void:
    message_label.text = message
