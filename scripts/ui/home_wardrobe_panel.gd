extends CanvasLayer

var _panel: PanelContainer
var _status: Label

func _ready() -> void:
    _panel = PanelContainer.new()
    _panel.visible = false
    _panel.set_anchors_preset(Control.PRESET_CENTER)
    _panel.position = Vector2(-150, -120)
    _panel.custom_minimum_size = Vector2(300, 240)
    add_child(_panel)

    var layout := VBoxContainer.new()
    layout.add_theme_constant_override("separation", 10)
    _panel.add_child(layout)

    var title := Label.new()
    title.text = "LEMARI SONO"
    title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    layout.add_child(title)

    _status = Label.new()
    _status.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    layout.add_child(_status)

    _add_choice(layout, "Singlet + celana pendek", 1)
    _add_choice(layout, "Tanpa atasan + celana pendek", 2)
    _add_choice(layout, "Pakaian kerja", 0)

    var close_button := Button.new()
    close_button.text = "Tutup"
    close_button.pressed.connect(close)
    layout.add_child(close_button)
    var player := get_tree().get_first_node_in_group("player")
    if player != null and player.has_signal("bath_status_changed"):
        var callback := Callable(self, "_on_bath_status_changed")
        if not player.is_connected("bath_status_changed", callback):
            player.connect("bath_status_changed", callback)

func _on_bath_status_changed(_is_bathed: bool) -> void:
    var player := get_tree().get_first_node_in_group("player")
    if player == null or not _panel.visible:
        return
    _status.text = "Sudah mandi." if player.has_bathed else "Mandi dahulu sebelum berganti pakaian."
    _refresh_buttons(player)

func open_for_player(player: Node) -> void:
    if not is_instance_valid(player):
        return
    _status.text = "Sudah mandi." if player.has_bathed else "Mandi dahulu sebelum berganti pakaian."
    _panel.visible = true
    _refresh_buttons(player)

func _refresh_buttons(player: Node) -> void:
    var layout := _panel.get_child(0) as VBoxContainer
    var targets: Array[int] = [1, 2, 0]
    for index in range(3):
        var button := layout.get_child(index + 2) as Button
        var target_outfit := targets[index]
        button.disabled = (not player.has_bathed and player.get_outfit() != target_outfit) or player.get_outfit() == target_outfit

func _add_choice(layout: VBoxContainer, label_text: String, target_outfit: int) -> void:
    var button := Button.new()
    button.text = label_text
    button.pressed.connect(_choose_outfit.bind(target_outfit))
    layout.add_child(button)

func _choose_outfit(target_outfit: int) -> void:
    var player := get_tree().get_first_node_in_group("player")
    if player == null:
        return
    if player.get_outfit() == target_outfit:
        close()
        return
    if not player.has_bathed:
        _status.text = "Sono harus mandi dahulu."
        return
    player.set_outfit(target_outfit)
    if target_outfit == 0:
        player.set_bathed(false)
    _status.text = "Pakaian berhasil diganti."
    close()

func close() -> void:
    _panel.visible = false
