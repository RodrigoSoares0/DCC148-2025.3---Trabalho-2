extends Area2D

@export var speed = 400.0 

func _ready():
	$AnimatedSprite2D.play("move")
	
func _physics_process(delta):
	position.x += speed * delta 

func _on_body_entered(body):
	if body.name == "Player":
		if body.has_method("take_damage"):
			body.take_damage()
		queue_free() 
	elif body is TileMap: 
		queue_free()
