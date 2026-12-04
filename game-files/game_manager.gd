extends Node

#TODO: Make fishing rod switchable and follow mouse cursor movements
#Add enemy state that is slow and collectable by fishing rod, but not shootable
#Add a check if the game is over or not depedning if player has died. When that happens, show game over screen
#@export var score_label : Label
#@export var state_label : Label
#@export var game_over_panel: Control
#@export var restart_button: Button
var is_game_over = false
func _ready() -> void:
	is_game_over = false
	_update_score(0)
	_set_viewport()

	#if game_over_panel:
		#game_over_panel.visible = false
		## Ensure UI still responds if you pause the scene tree later
		#game_over_panel.process_mode = Node.PROCESS_MODE_ALWAYS
#
	#if restart_button:
		#restart_button.process_mode = Node.PROCESS_MODE_ALWAYS
		#restart_button.pressed.connect(_on_restart_pressed)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func on_death(entity : Node2D) -> void:
	#TODO:Hard coded. Fix
	var points = 500
	if points != null:
		_update_score(points)
	else:
		_on_player_death()
	
	
func _on_player_death() -> void:
	#show game over, restart, and score
	is_game_over = true
	#_show_game_over_screen()
	#get_tree().paused = true
	
#func _show_game_over_screen() -> void:
	#if state_label:
		#state_label.text = "Final Score: " + str(score)
	#if game_over_panel:
		#game_over_panel.visible = true
func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
func _update_score(points: int) -> void:
	if is_instance_valid($HUD):
		$HUD.update_score(points)
func _set_viewport():
	var root := get_tree().root
	root.content_scale_size = Vector2i(1280,720)
	root.content_scale_mode = Window.CONTENT_SCALE_MODE_CANVAS_ITEMS
	root.content_scale_aspect = Window.CONTENT_SCALE_ASPECT_EXPAND
