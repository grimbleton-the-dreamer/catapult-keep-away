
@abstract
class_name enemy extends Node2D

@export var attack : Attack
@export var hitbox : HitBox
@export var health : Health
@export var spawner : Spawner
#@export var points : int

func _ready() -> void:
	if spawner and spawner.get("projectile_scene") != null:
		spawner.isActive = true
	pass 


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
