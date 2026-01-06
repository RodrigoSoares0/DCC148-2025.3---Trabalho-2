extends CanvasLayer

@onready var lives_label = $Control/Label

func _ready():
	GameManager.hud_reference = self
	update_lives_text()

func update_lives_text():
	if lives_label:
		lives_label.text = "VIDAS: " + str(GameManager.current_lives)
