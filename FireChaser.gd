extends Area2D

@export var speed = 150.0
@export var fireball_scene: PackedScene

@onready var anim_sprite = $AnimatedSprite2D 

func _ready():
	anim_sprite.play("move")

func _physics_process(delta):
	position.x += speed * delta

func _on_body_entered(body):
	if body.name == "Player":
		if body.has_method("take_damage"):
			body.take_damage()

func _on_timer_timeout():
	if fireball_scene:
		anim_sprite.play("attack")
		
		spawn_fireball()
		
		await anim_sprite.animation_finished
		
		anim_sprite.play("move")
		
		$Timer.wait_time = randf_range(1.0, 3.0)
		$Timer.start()

func spawn_fireball():
	var ball = fireball_scene.instantiate()
	ball.global_position = global_position
	get_parent().add_child(ball)
