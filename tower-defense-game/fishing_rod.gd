extends Node2D

@export var follow_speed: float = 260.0
@export var follow_distance: float = 48.0
@export var toggle_mode: bool = false # false = hold left-click to drag, true = click to toggle follow

@onready var area_2d: Area2D = $Area2D

var active: bool = false
var drag_offset: Vector2 = Vector2.ZERO


func _ready() -> void:
	if area_2d == null:
		push_warning("Missing child Area2D on %s" % name)
		return

	area_2d.input_pickable = true
	if not area_2d.input_event.is_connected(_on_area_2d_input_event):
		area_2d.input_event.connect(_on_area_2d_input_event)


func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		if toggle_mode:
			active = not active
		else:
			active = true
			drag_offset = global_position - get_global_mouse_position()
		get_viewport().set_input_as_handled()


func _unhandled_input(event: InputEvent) -> void:
	if not toggle_mode and active and event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and not event.pressed:
		active = false


func _process(delta: float) -> void:
	if not active:
		return

	var mouse_pos: Vector2 = get_global_mouse_position()

	if not toggle_mode:
		var drag_target: Vector2 = mouse_pos + drag_offset
		global_position = global_position.move_toward(drag_target, follow_speed * delta)
		return

	var to_mouse: Vector2 = mouse_pos - global_position
	if to_mouse.length() <= follow_distance:
		return

	var follow_target: Vector2 = mouse_pos - to_mouse.normalized() * follow_distance
	global_position = global_position.move_toward(follow_target, follow_speed * delta)
