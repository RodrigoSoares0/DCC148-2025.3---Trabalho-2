extends Area2D
@export var next_scene_path = "res://scenes/Level2.tscn" 

func _on_body_entered(body):
	if body.name == "Player":
		GameManager.gain_life()
		call_deferred("change_level")

func change_level():
	get_tree().change_scene_to_file(next_scene_path)
