extends Control

## Swipe-to-tap minigame. Drag from the upper-left guide mark to the lower-right mark.
signal finished(success: bool, grade: String)

var target_tree: RubberTree
var drawing := false
var points: PackedVector2Array = []
var message := "Geser jari mengikuti garis sadap"
var result_grade := ""
var result_success := false

const GUIDE_START := Vector2(0.38, 0.43)
const GUIDE_END := Vector2(0.62, 0.59)
const BASE_TOLERANCE := 34.0
var tolerance := BASE_TOLERANCE

func _ready() -> void:
    set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    mouse_filter = Control.MOUSE_FILTER_STOP
    visible = false

func start(tree: RubberTree) -> void:
    target_tree = tree
    tolerance = BASE_TOLERANCE + UpgradeManager.get_tapping_tolerance_bonus()
    points.clear()
    drawing = false
    message = "Geser dari titik awal ke titik akhir"
    result_grade = ""
    result_success = false
    visible = true
    queue_redraw()

func _draw() -> void:
    if not visible:
        return
    var size := get_viewport_rect().size
    draw_rect(Rect2(Vector2.ZERO, size), Color(0.02, 0.04, 0.03, 0.86))
    var center := size * 0.5
    var trunk := Rect2(center + Vector2(-100, -155), Vector2(200, 310))
    draw_rect(trunk, Color("#765033"))
    for y in range(0, 300, 24):
        draw_line(Vector2(trunk.position.x + 8, trunk.position.y + y), Vector2(trunk.end.x - 8, trunk.position.y + y), Color("#875d3a"), 2.0)
    var a := size * GUIDE_START
    var b := size * GUIDE_END
    draw_line(a, b, Color("#f4d66e"), 12.0)
    draw_line(a, b, Color("#fff0b5"), 3.0)
    draw_circle(a, 12.0, Color("#80d18b"))
    draw_circle(b, 12.0, Color("#e7a45c"))
    if points.size() > 1:
        for i in range(points.size() - 1):
            draw_line(points[i], points[i + 1], Color("#ffffff"), 7.0)
    var font := ThemeDB.fallback_font
    draw_string(font, Vector2(24, 42), "MINIGAME PENYADAPAN", HORIZONTAL_ALIGNMENT_LEFT, -1, 24, Color("#fff0c9"))
    draw_string(font, Vector2(24, size.y - 34), message, HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color("#fff0c9"))
    if result_grade != "":
        draw_string(font, Vector2(24, 78), "HASIL: " + result_grade, HORIZONTAL_ALIGNMENT_LEFT, -1, 24, Color("#f4d66e"))

func _input(event: InputEvent) -> void:
    if not visible:
        return
    if event is InputEventScreenTouch:
        if event.pressed:
            _begin_stroke(event.position)
        else:
            _finish_stroke()
    elif event is InputEventScreenDrag:
        _add_point(event.position)
    elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
        if event.pressed:
            _begin_stroke(event.position)
        else:
            _finish_stroke()
    elif event is InputEventMouseMotion and drawing and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
        _add_point(event.position)

func _to_local_position(viewport_position: Vector2) -> Vector2:
    return get_global_transform_with_canvas().affine_inverse() * viewport_position

func _begin_stroke(viewport_position: Vector2) -> void:
    var position := _to_local_position(viewport_position)
    drawing = true
    points.clear()
    points.append(position)
    queue_redraw()

func _add_point(viewport_position: Vector2) -> void:
    if not drawing:
        return
    points.append(_to_local_position(viewport_position))
    queue_redraw()

func _finish_stroke() -> void:
    if not drawing:
        return
    drawing = false
    var score := _calculate_accuracy()
    if score >= 50.0:
        result_success = true
        if score >= 95.0:
            result_grade = "S"
        elif score >= 85.0:
            result_grade = "A"
        elif score >= 70.0:
            result_grade = "B"
        else:
            result_grade = "C"
        message = "Sayatan berhasil! Kualitas " + result_grade
        if is_instance_valid(target_tree):
            target_tree.begin_tapping(result_grade)
        finished.emit(true, result_grade)
    else:
        result_success = false
        result_grade = "Gagal"
        message = "Sayatan meleset. Coba lagi."
        finished.emit(false, "F")
    queue_redraw()

func _calculate_accuracy() -> float:
    if points.size() < 2:
        return 0.0
    var size := self.size
    var a := size * GUIDE_START
    var b := size * GUIDE_END
    var total := 0.0
    for point in points:
        var nearest := Geometry2D.get_closest_point_to_segment(point, a, b)
        var distance := point.distance_to(nearest)
        total += clampf(1.0 - distance / tolerance, 0.0, 1.0)
    var coverage := points[0].distance_to(a) < 70.0 and points[-1].distance_to(b) < 70.0
    if not coverage:
        return 0.0
    return (total / float(points.size())) * 100.0

func close_minigame() -> void:
    visible = false
    target_tree = null
