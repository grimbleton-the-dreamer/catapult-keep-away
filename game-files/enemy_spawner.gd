class_name EnemySpawner
extends Node2D

signal enemy_spawned(enemy: Node)

@export var enemy_scenes: Array[PackedScene] = []
@export var spawn_interval: float = 1.5
@export var max_active_enemies: int = 12
@export var edge_padding: float = 24.0
@export var top_half_ratio: float = 0.5
@export var autostart: bool = true

@export_group("Optional References")
@export var spawn_parent: Node
@export var enemy_group: StringName = &"enemies"

var _rng := RandomNumberGenerator.new()
var _timer := Timer.new()
var _active_enemies: Array[Node] = []


func _ready() -> void:
	_rng.randomize()
	_setup_timer()
	if autostart:
		start_spawning()


func _setup_timer() -> void:
	_timer.wait_time = maxf(0.05, spawn_interval)
	_timer.one_shot = false
	_timer.timeout.connect(spawn_enemy)
	add_child(_timer)


func start_spawning() -> void:
	_timer.wait_time = maxf(0.05, spawn_interval)
	_timer.start()


func stop_spawning() -> void:
	_timer.stop()


func spawn_enemy() -> Node:
	if enemy_scenes.is_empty():
		return null

	_cleanup_freed_enemies()
	if max_active_enemies > 0 and _active_enemies.size() >= max_active_enemies:
		return null

	var scene: PackedScene = enemy_scenes[_rng.randi_range(0, enemy_scenes.size() - 1)]
	if scene == null:
		return null

	var enemy: Node = scene.instantiate()
	var target_parent: Node = _get_spawn_parent()
	if target_parent == null:
		enemy.queue_free()
		return null

	var spawn_pos: Vector2 = get_random_top_half_global_pos()
	if enemy_group != &"":
		enemy.add_to_group(enemy_group)

	target_parent.add_child(enemy)
	if enemy is Node2D:
		enemy.global_position = spawn_pos

	_active_enemies.append(enemy)
	enemy.tree_exited.connect(_on_enemy_exited.bind(enemy), CONNECT_ONE_SHOT)
	enemy_spawned.emit(enemy)
	return enemy


func get_random_top_half_global_pos() -> Vector2:
	var vp_size: Vector2 = get_viewport().get_visible_rect().size
	var cam: Camera2D = get_viewport().get_camera_2d()

	var world_w: float = vp_size.x
	var world_h: float = vp_size.y
	var top_left: Vector2 = Vector2.ZERO

	if cam != null:
		world_w /= cam.zoom.x
		world_h /= cam.zoom.y
		var center: Vector2 = cam.get_screen_center_position()
		top_left = center - Vector2(world_w, world_h) * 0.5

	var min_x: float = top_left.x + edge_padding
	var max_x: float = maxf(min_x, top_left.x + world_w - edge_padding)

	var min_y: float = top_left.y + edge_padding
	var max_y: float = maxf(min_y, top_left.y + world_h * clampf(top_half_ratio, 0.05, 1.0) - edge_padding)

	return Vector2(
		_rng.randf_range(min_x, max_x),
		_rng.randf_range(min_y, max_y)
	)


func _get_spawn_parent() -> Node:
	if is_instance_valid(spawn_parent):
		return spawn_parent
	return get_tree().current_scene


func _cleanup_freed_enemies() -> void:
	for i in range(_active_enemies.size() - 1, -1, -1):
		if not is_instance_valid(_active_enemies[i]):
			_active_enemies.remove_at(i)


func _on_enemy_exited(enemy: Node) -> void:
	_active_enemies.erase(enemy)
