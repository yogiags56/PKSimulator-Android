class_name RubberTree
extends Area2D

signal selected(tree: RubberTree)
signal tree_changed

enum TreeState { READY_TO_TAP, COLLECTING, READY_TO_HARVEST, RECOVERING }

@export var tree_level: int = 1
@export var latex_yield_kg: float = 2.5
@export var collection_game_minutes: float = 120.0
@export var recovery_game_minutes: float = 240.0
@export var game_minutes_per_real_second: float = 5.0

var state: TreeState = TreeState.READY_TO_TAP
var progress_game_minutes: float = 0.0
var latex_quality: String = "B"

const TRUNK := Color("#765033")
const LEAF_DARK := Color("#245b35")
const LEAF_LIGHT := Color("#397d42")
const BOWL := Color("#e1d7b8")
const LATEX := Color("#f4f0df")

func _ready() -> void:
    add_to_group("rubber_trees")
    input_event.connect(_on_input_event)
    queue_redraw()

func _process(delta: float) -> void:
    if state == TreeState.COLLECTING:
        progress_game_minutes += delta * game_minutes_per_real_second
        if progress_game_minutes >= collection_game_minutes:
            progress_game_minutes = collection_game_minutes
            state = TreeState.READY_TO_HARVEST
            tree_changed.emit()
            queue_redraw()
    elif state == TreeState.RECOVERING:
        progress_game_minutes += delta * game_minutes_per_real_second
        if progress_game_minutes >= recovery_game_minutes:
            progress_game_minutes = 0.0
            state = TreeState.READY_TO_TAP
            tree_changed.emit()
            queue_redraw()

func _draw() -> void:
    # Shadow, canopy, trunk, and latex bowl in a compact pixel-art style.
    draw_rect(Rect2(-19, 28, 38, 7), Color("#30432b"))
    draw_rect(Rect2(-28, -37, 56, 34), LEAF_DARK)
    draw_rect(Rect2(-21, -51, 42, 26), LEAF_LIGHT)
    draw_rect(Rect2(-9, -61, 18, 17), Color("#4a9148"))
    draw_rect(Rect2(-7, -13, 14, 43), TRUNK)
    draw_rect(Rect2(8, 17, 13, 10), BOWL)
    if state == TreeState.COLLECTING or state == TreeState.READY_TO_HARVEST:
        draw_rect(Rect2(10, 19, 9, 5), LATEX)
    if state == TreeState.READY_TO_HARVEST:
        draw_rect(Rect2(-4, -8, 8, 4), Color("#f3d36f"))
    if state == TreeState.RECOVERING:
        draw_rect(Rect2(-4, -8, 8, 4), Color("#9a9a83"))

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
    if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
        selected.emit(self)
    elif event is InputEventScreenTouch and event.pressed:
        selected.emit(self)

func begin_tapping(quality: String = "B") -> bool:
    if state != TreeState.READY_TO_TAP:
        return false
    state = TreeState.COLLECTING
    progress_game_minutes = 0.0
    latex_quality = quality
    tree_changed.emit()
    queue_redraw()
    return true

func harvest_latex() -> Dictionary:
    if state != TreeState.READY_TO_HARVEST:
        return {}
    var quality_bonus := 1.0
    match latex_quality:
        "S": quality_bonus = 1.20
        "A": quality_bonus = 1.10
        "B": quality_bonus = 1.00
        "C": quality_bonus = 0.90
    var upgrade_bonus := UpgradeManager.get_latex_yield_multiplier()
    var result := latex_yield_kg * (1.0 + float(tree_level - 1) * 0.10) * quality_bonus * upgrade_bonus
    var harvested := snappedf(result, 0.1)
    var harvested_quality := latex_quality
    state = TreeState.RECOVERING
    progress_game_minutes = 0.0
    tree_changed.emit()
    queue_redraw()
    return {"amount": harvested, "quality": harvested_quality}

func get_state_label() -> String:
    match state:
        TreeState.READY_TO_TAP: return "Belum disadap"
        TreeState.COLLECTING: return "Getah sedang terkumpul"
        TreeState.READY_TO_HARVEST: return "Siap dipanen"
        TreeState.RECOVERING: return "Pemulihan"
    return "Tidak diketahui"

func get_progress_text() -> String:
    if state == TreeState.COLLECTING:
        return "%d / %d menit" % [int(progress_game_minutes), int(collection_game_minutes)]
    if state == TreeState.RECOVERING:
        return "%d / %d menit" % [int(progress_game_minutes), int(recovery_game_minutes)]
    return "—"

func get_progress_ratio() -> float:
    if state == TreeState.COLLECTING:
        return clampf(progress_game_minutes / collection_game_minutes, 0.0, 1.0)
    if state == TreeState.RECOVERING:
        return clampf(progress_game_minutes / recovery_game_minutes, 0.0, 1.0)
    return 1.0 if state == TreeState.READY_TO_HARVEST else 0.0

func get_save_data() -> Dictionary:
    return {"state": int(state), "progress": progress_game_minutes, "quality": latex_quality, "level": tree_level}

func load_save_data(data: Dictionary) -> void:
    state = clampi(int(data.get("state", 0)), 0, 3) as TreeState
    progress_game_minutes = clampf(float(data.get("progress", 0.0)), 0.0, collection_game_minutes if state == TreeState.COLLECTING else recovery_game_minutes)
    latex_quality = str(data.get("quality", "B"))
    tree_level = maxi(1, int(data.get("level", tree_level)))
    queue_redraw()
