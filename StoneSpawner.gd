extends Node2D

@export var stone_scene: PackedScene 

@export var throw_force = Vector2(-200, -50)

func _on_timer_timeout():
	if stone_scene:
		spawn_stone()

func spawn_stone():
	var new_stone = stone_scene.instantiate()
	
	new_stone.global_position = global_position
	
	get_parent().add_child(new_stone)
	
	if new_stone is RigidBody2D:
		new_stone.apply_central_impulse(throw_force)
