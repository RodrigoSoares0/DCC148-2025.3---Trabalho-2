extends CharacterBody2D

@export var speed = 200.0
@export var jump_force = -380.0

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

var external_force = Vector2.ZERO 

var is_safe_from_wind = false 

@onready var animated_sprite = $AnimatedSprite2D

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += gravity * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		jump()

	var direction = Input.get_axis("ui_left", "ui_right")
	
	if direction:
		velocity.x = direction * speed

		if direction < 0:
			animated_sprite.flip_h = true
		else:
			animated_sprite.flip_h = false
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	if not is_safe_from_wind:
		velocity += external_force
	
	update_animations(direction)

	move_and_slide()
	
	if position.y > 1000: 
		die()

func jump():
	velocity.y = jump_force

func update_animations(direction):
	if is_on_floor():
		if direction != 0:
			animated_sprite.play("run")
		else:
			animated_sprite.play("idle")
	else:
		animated_sprite.play("jump")


func bounce():
	velocity.y = jump_force * 0.8 
	print("Bounce no inimigo!")

func apply_wind(force: Vector2):
	external_force = force

func set_safety(safe: bool):
	is_safe_from_wind = safe
	if safe:
		velocity.x = 0 

func take_damage():
	GameManager.lose_life()

func die():
	get_tree().reload_current_scene()
