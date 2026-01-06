extends Node

@export var player_path: NodePath 
@export var ui_warning_path: NodePath 
@export var fog_overlay: ColorRect 

@export var push_force = 600.0 
@export var wind_duration = 2.0 

@export var fog_intensity = 0.4 


@onready var player = get_node(player_path)
@onready var warning_sign = get_node(ui_warning_path)

func _ready():
	if fog_overlay:
		fog_overlay.color.a = 0.0
		
	start_wind_cycle()

func start_wind_cycle():
	while true: 
		var wait_time = randf_range(3.0, 7.0)
		await get_tree().create_timer(wait_time).timeout
		
		var direction = 1 if randf() > 0.5 else -1
		
		show_warning(direction)
		await get_tree().create_timer(1.5).timeout 
		hide_warning()
		
		var force_vector = Vector2(direction * push_force, 0)
		if player.has_method("apply_wind"):
			player.apply_wind(force_vector)
		
		start_wind_effect()
		
		await get_tree().create_timer(wind_duration).timeout
		
		if player.has_method("apply_wind"):
			player.apply_wind(Vector2.ZERO)
			
		stop_wind_effect()

func start_wind_effect():
	if fog_overlay:
		var tween = create_tween()
		tween.tween_property(fog_overlay, "color:a", fog_intensity, 0.5)

func stop_wind_effect():
	if fog_overlay:
		var tween = create_tween()
		tween.tween_property(fog_overlay, "color:a", 0.0, 1.0)

func show_warning(dir):
	if warning_sign:
		warning_sign.visible = true
		if warning_sign is Label:
			if dir == 1: warning_sign.text = ">>> VENTO >>>"
			else: warning_sign.text = "<<< VENTO <<<"
		elif warning_sign is TextureRect:
			warning_sign.flip_h = (dir == -1)

func hide_warning():
	if warning_sign:
		warning_sign.visible = false
