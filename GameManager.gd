extends Node

var max_lives = 8       
var current_lives = 3   

var hud_reference = null

func _ready():
	pass

func gain_life():
	if current_lives < max_lives:
		current_lives += 2
		
		if hud_reference and hud_reference.has_method("update_lives_text"):
			hud_reference.update_lives_text()

func lose_life():
	current_lives -= 1
	
	if hud_reference and hud_reference.has_method("update_lives_text"):
		hud_reference.update_lives_text()

	if current_lives <= 0:
		game_over()
	else:
		restart_level()

func restart_level():
	await get_tree().create_timer(0.1).timeout
	get_tree().reload_current_scene()

func game_over():
	current_lives = 3 
	get_tree().change_scene_to_file("res://MainMenu.tscn")
