extends Area2D

@export var rise_speed = 25.0 

func _physics_process(delta):
	position.y -= rise_speed * delta

func _on_body_entered(body):
	if body.name == "Player":
		body.take_damage()
