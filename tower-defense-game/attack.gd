extends Node2D
class_name Attack
@export var strength_value : int
var parent_groups : Array

func _ready() -> void:
	var parent_node = get_parent()
	if parent_node:
		parent_groups = parent_node.get_groups()

#TODO: Fix this to ensure group is passed on from parent
func is_allied_damage(other_groups : Array) -> bool:
	for group in other_groups:
		if group in parent_groups:
			return true
	return false
