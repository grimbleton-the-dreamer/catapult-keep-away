extends Spawner
class_name Timeout_Spawner

#TODO: Don't do stuff like this 
func create_spawner(group : String, active : bool, timer : Timer, resource : PackedScene) -> Spawner:
	var self_scene = self.scene_file_path
	var instance = super._create_spawner(self_scene,group,active,timer,resource) as Timeout_Spawner
	#var instance = super(group,active,timer,resource)
	_timer_mode()
	return instance
func _ready() -> void:
	_timer_mode()
	pass # Replace with function body.
func _timer_mode():
	if spawn_timer and isActive and spawn_resource is PackedScene:
		spawn_timer.timeout.connect(_on_timeout)
	else:
		push_warning("One or more spawner requirements missing!")
func _on_timeout():
	spawn_object()
