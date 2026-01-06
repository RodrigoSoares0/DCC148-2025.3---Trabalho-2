extends Control

func _on_btn_play_pressed():

	get_tree().change_scene_to_file("res://Level_1.tscn")

func _on_btn_credits_pressed():
	get_tree().change_scene_to_file("res://Credits.tscn")

func _on_btn_quit_pressed():
	get_tree().quit()
