class_name Player extends CharacterBody2D

#@export var attack : Attack
@export var hitbox : HitBox
@export var health : Health
@export var speed = 100
const attack_spawner : PackedScene = preload("res://input_spawner.tscn")
@onready var projectile : PackedScene = preload("res://bullet.tscn")
#TODO: On ready connect to parent node if of type 2d follower or whatever it's called

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#TODO: Set projectile properties
	#_connect_to_path()
	#var AS_instance = attack_spawner.instantiate()
	#AS_instance.set_resource(projectile)
	#AS_instance.input_trigger = "ui_accept"
	#AS_instance.position = Vector2(0,-28)
	#AS_instance.isActive = true
	#add_child(AS_instance)
	pass # Replace with function body.
#TODO: Why is there stuttering??
func get_movement():
	if Input.is_action_pressed("ui_right"):
		var input_direction = Vector2(1,0)
		velocity = input_direction * speed
	elif Input.is_action_pressed("ui_left"):
		var input_direction = Vector2(-1,0)
		velocity = input_direction * speed
	else:
		velocity = Vector2(0,0) * speed
		
	if Input.is_action_just_released("ui_right") or Input.is_action_just_pressed("ui_left"):
		velocity = Vector2(0,0) * speed
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:

	pass

func _physics_process(delta):
	if Input.is_action_pressed("ui_right"):
		var input_direction = Vector2(1,0)
		velocity = input_direction * speed * delta
	elif Input.is_action_pressed("ui_left"):
		var input_direction = Vector2(-1,0)
		velocity = input_direction * speed * delta
	else:
		velocity = Vector2(0,0) * speed * delta
	
	#TODO: This is fairly abrupt. I'd like to add a little slow down. Maybe frame based?
	if Input.is_action_just_released("ui_right") or Input.is_action_just_pressed("ui_left"):
		#TODO: Idea for control improvement 75% speed -> 40% speed -> 20% speed -> 5% speed -> 0
		velocity = Vector2(0,0) * speed * delta
	get_movement()
	move_and_slide()
	
func _connect_to_path():
	var parent = get_parent()
	#Absolutely catastrophic error. We should crash always if this happens. This will only happen if it's my fault.
	if not parent is PathFollow2D:
		get_tree().quit()
	#TODO: Figure out how to connect player.input actions to path movement
	#parent.connect("_update_path_params")
	
