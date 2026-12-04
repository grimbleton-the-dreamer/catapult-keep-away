extends Node2D
class_name Spawner
@export var isActive : bool
@export var spawn_timer : Timer
@export var spawn_resource : PackedScene
@export var child_scale : float

# I don't need this if I'm smart with how I deploy my spawners (use the GUI!)
func _create_spawner(child : PackedScene, group : String, active : bool, timer : Timer, resource : PackedScene) -> Spawner:
	var instance = child.instantiate()
	if not instance is Spawner:
		push_error("Supplied scene does not inherit from type 'Spawner'")
		instance.queue_free()
		return null
	instance.add_to_group(group)
	instance.isActive = active
	instance.spawn_timer = timer
	instance.spawn_resource = resource
	
	return instance

func spawn_object():
	var parent_group: String = get_groups()[0]
	var spawnee = spawn_resource.instantiate()
	spawnee.add_to_group(parent_group)
	spawnee.position = global_position
	spawnee.scale = Vector2.ONE * child_scale
	get_tree().current_scene.add_child(spawnee)


	

	
