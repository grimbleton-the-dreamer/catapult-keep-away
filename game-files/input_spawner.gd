extends Spawner
class_name Input_Spawner
@export var input_trigger : String

func create_spawner(group : String, active : bool, timer : Timer, resource : PackedScene,input : String) -> Spawner:
	var self_scene = self.scene_file_path
	var instance = super._create_spawner(self_scene,group,active,timer,resource) as Input_Spawner
	#var instance = super(group,active,timer,resource)
	instance.input_trigger = input
	return instance
func _ready() -> void:
	spawn_timer.timeout.connect(_on_input_timeout)
#TODO: Adjust cool down and add firing animation
func _input(InputEvent) -> void:
	if spawn_timer and input_trigger != "" and spawn_resource is PackedScene:
		if(Input.is_action_just_pressed(input_trigger) and not isActive):
			print_debug("Input projectile fired!!")
			spawn_object()
			isActive = true
			spawn_timer.start()
	else:
		push_warning("One or more input prerequisites not established:\nSpawn timer: %s\nInput trigger: %s\nSpawn resource: %s", [spawn_timer.to_string(),input_trigger,spawn_resource.to_string()])
func _on_input_timeout():
	isActive = false
	

	
