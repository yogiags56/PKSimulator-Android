extends CanvasLayer

## Staged shower routine. Visual sprite animation is a separate asset integration task.

const STEPS := [
    {"title": "MENGAMBIL AIR", "description": "Sono mengambil air dari bak penampungan dengan gayung."},
    {"title": "MENGGUYUR BADAN", "description": "Sono mengguyur badan hingga basah."},
    {"title": "KERAMAS", "description": "Sono membasahi dan mencuci rambutnya."},
    {"title": "SABUNAN", "description": "Sono membersihkan badan dengan sabun."},
    {"title": "SIKAT GIGI", "description": "Sono menyikat gigi menggunakan sikat dan pasta gigi."},
    {"title": "MEMBILAS", "description": "Sono membilas sabun dari badan dan wajah."},
    {"title": "MENGERINGKAN BADAN", "description": "Sono mengeringkan badan dengan handuk."}
]

var _player: Node
var _panel: PanelContainer
var _step_label: Label
var _description_label: Label
var _progress: ProgressBar
var _action_button: Button
var _completed := false
var _shower_sprite: AnimatedSprite2D

const SHOWER_FRAMES_PATH := "res://assets/sprites/sono/sono_shower_frames.tres"
const STEP_ANIMATIONS := ["scoop_front", "pour_front", "shampoo_front", "soap_front", "brush_teeth_front", "rinse_front", "dry_front"]

func _ready() -> void:
    add_to_group("shower_activity_ui")
    layer = 30
    _build_ui()
    _build_sprite_preview()
    hide()

func open_for_player(player: Node) -> void:
    if not is_instance_valid(player):
        return
    _player = player
    _completed = false
    if _player.has_method("set_activity_locked"):
        _player.set_activity_locked(true)
    _show_step(0)
    show()

func _build_ui() -> void:
    _panel = PanelContainer.new()
    _panel.set_anchors_preset(Control.PRESET_CENTER)
    _panel.position = Vector2(-190, -145)
    _panel.custom_minimum_size = Vector2(420, 390)
    add_child(_panel)

    var column := VBoxContainer.new()
    column.add_theme_constant_override("separation", 12)
    _panel.add_child(column)

    var heading := Label.new()
    heading.text = "RUTINITAS MANDI SONO"
    heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    heading.add_theme_font_size_override("font_size", 20)
    column.add_child(heading)

    _step_label = Label.new()
    _step_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    _step_label.add_theme_font_size_override("font_size", 17)
    column.add_child(_step_label)

    _description_label = Label.new()
    _description_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    _description_label.custom_minimum_size = Vector2(0, 64)
    column.add_child(_description_label)

    _progress = ProgressBar.new()
    _progress.max_value = STEPS.size()
    _progress.show_percentage = false
    column.add_child(_progress)

    _action_button = Button.new()
    _action_button.custom_minimum_size = Vector2(0, 48)
    _action_button.pressed.connect(_on_action_pressed)
    column.add_child(_action_button)

    var cancel_button := Button.new()
    cancel_button.text = "BATAL / TUTUP"
    cancel_button.pressed.connect(_cancel)
    column.add_child(cancel_button)

func _build_sprite_preview() -> void:
    _shower_sprite = AnimatedSprite2D.new()
    _shower_sprite.name = "SonoShowerSprite"
    _shower_sprite.position = Vector2(0, -54)
    _shower_sprite.scale = Vector2(2.0, 2.0)
    _shower_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
    _shower_sprite.visible = false
    _panel.add_child(_shower_sprite)
    if ResourceLoader.exists(SHOWER_FRAMES_PATH):
        var resource := load(SHOWER_FRAMES_PATH) as SpriteFrames
        if resource != null:
            _shower_sprite.sprite_frames = resource
            _shower_sprite.visible = true

func _play_step_animation(index: int) -> void:
    if _shower_sprite == null or _shower_sprite.sprite_frames == null:
        return
    var animation_name := STEP_ANIMATIONS[clampi(index, 0, STEP_ANIMATIONS.size() - 1)]
    if _shower_sprite.sprite_frames.has_animation(animation_name):
        _shower_sprite.play(animation_name)

func _show_step(index: int) -> void:
    _progress.value = index
    _completed = index >= STEPS.size()
    if _completed:
        if _shower_sprite != null:
            _shower_sprite.stop()
        _step_label.text = "MANDI SELESAI"
        _description_label.text = "Sono sudah bersih dan siap memilih pakaian."
        _action_button.text = "SELESAI"
        return
    var step: Dictionary = STEPS[index]
    _step_label.text = "%d/%d  •  %s" % [index + 1, STEPS.size(), str(step.title)]
    _description_label.text = str(step.description)
    _play_step_animation(index)
    _action_button.text = "LANJUT"

func _on_action_pressed() -> void:
    if _completed:
        if is_instance_valid(_player) and _player.has_method("set_activity_locked"):
            _player.set_activity_locked(false)
        hide()
        return
    var next_index := int(_progress.value) + 1
    if next_index >= STEPS.size():
        if is_instance_valid(_player) and _player.has_method("take_shower"):
            _player.take_shower()
        _show_step(STEPS.size())
        return
    _show_step(next_index)

func _cancel() -> void:
    if is_instance_valid(_player) and _player.has_method("set_activity_locked"):
        _player.set_activity_locked(false)
    if _shower_sprite != null:
        _shower_sprite.stop()
    hide()

func _notification(what: int) -> void:
    if what == NOTIFICATION_PREDELETE and is_instance_valid(_player) and _player.has_method("set_activity_locked"):
        _player.set_activity_locked(false)
