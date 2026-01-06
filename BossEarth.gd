extends CharacterBody2D

@export var max_hp = 3
@export var speed = 60.0  
@export var gravity = 980.0

var current_hp = 3
var player_ref = null  

@onready var sprite = $AnimatedSprite2D

func _ready():
	current_hp = max_hp
	
	player_ref = get_parent().get_node_or_null("Player")

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += gravity * delta
	
	if player_ref:
		var direction_vector = player_ref.global_position - global_position
		
		var direction_x = sign(direction_vector.x)
		
		velocity.x = direction_x * speed
		
		sprite.play("walk")
		if direction_x > 0:
			sprite.flip_h = false 
		else:
			sprite.flip_h = true  
	else:
		velocity.x = 0

	move_and_slide()

func take_damage():
	current_hp -= 1
	
	sprite.modulate = Color(1, 0, 0) 
	await get_tree().create_timer(0.1).timeout
	sprite.modulate = Color(1, 1, 1) 
	
	if current_hp <= 0:
		die()

func die():
	var gate = get_parent().get_node_or_null("BossGate")
	if gate: gate.queue_free()
	queue_free()

func _on_head_area_body_entered(body):
	if body.name == "Player":
		if body.velocity.y > 0:
			body.bounce()
			take_damage()

func _on_body_area_body_entered(body):
	if body.name == "Player":
		if body.has_method("take_damage"):
			body.take_damage()
