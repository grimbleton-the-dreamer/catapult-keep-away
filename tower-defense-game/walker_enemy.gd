extends "res://enemy.gd"

#@export var movement_direction : Vector2
#@export var movement_speed = 10
@export var points : int
@export var movement_speed: float = 5
var movement_direction: Vector2 = Vector2.DOWN


func _process(delta: float) -> void:
	position += movement_direction * movement_speed * delta
# Called when the node enters the scene tree for the first time.
