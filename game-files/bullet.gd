extends RigidBody2D

@export var launchSpeed : int
@export var direction : Vector2
@onready var hurt_box: Area2D = $hurtBox 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$hurtBox.area_entered.connect(_on_bullet_hit)
	pass # Replace with function body.

#TODO: Want signal here to despawn on collision with foreign body
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	#TODO: Shouldn't this be a vector???
	linear_velocity = direction * launchSpeed
	pass
func _on_bullet_hit(body: Area2D) -> void:
	#TODO: Here we want to use an attack on the other guy and then do damage
	if body.has_method("damage"):
		body.damage(hurt_box)
	self.queue_free()
