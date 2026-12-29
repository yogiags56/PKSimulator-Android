extends CanvasLayer

var inventory_panel: Control
var inventory_button: Button

func _ready() -> void:
    inventory_panel = Control.new()
    inventory_panel.set_script(load("res://scripts/ui/inventory_panel.gd"))
    add_child(inventory_panel)

    inventory_button = Button.new()
    inventory_button.text = "🧺 TAS"
    inventory_button.custom_minimum_size = Vector2(100, 48)
    inventory_button.set_anchors_preset(Control.PRESET_TOP_LEFT)
    inventory_button.position = Vector2(18, 88)
    inventory_button.pressed.connect(_open_inventory)
    add_child(inventory_button)

func _open_inventory() -> void:
    inventory_panel.open_inventory()
