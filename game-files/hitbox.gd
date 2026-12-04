extends Area2D
class_name HitBox
@export var health_component : Health
var parent_groups : Array

func _ready() -> void:
	var parent_node = get_parent()
	if parent_node:
		parent_groups = parent_node.get_groups()
	
#TODO: Updating the score here is kinda cheating (adhoc stupid), but it'll work for this concept
func damage(attack: Attack):
	if health_component and not attack.is_allied_damage(parent_groups):
		health_component.damage(attack)
