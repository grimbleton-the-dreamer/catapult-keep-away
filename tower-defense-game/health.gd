extends Sprite2D
class_name Health


@export var Max_HP : int
@export var Current_HP : int
@export var health_bar : TextureProgressBar

func _ready() -> void:
	if health_bar:
		health_bar.max_value = Max_HP
		health_bar.value = Current_HP
		
func damage(attack : Attack):
	#If zombie behavoir occurs, add condition to check if HP is positive
	Current_HP -= attack.strength_value
	if health_bar:
		health_bar.value = Current_HP
	#if OS.has_feature("debug"):
	print("Current health reduced to %s" % Current_HP)
	if not (Current_HP > 0):
		var parent = get_parent()
		GameManager.on_death(parent)
		parent.queue_free()

func fill_health(HP : int):
	Current_HP += HP
	if health_bar:
		health_bar.value = Current_HP
