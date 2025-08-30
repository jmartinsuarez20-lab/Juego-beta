extends Node2D

@onready var player = $Player
@onready var hud = $HUD

func _ready():
	# Connect the player's health_changed signal to the HUD's update_health function
	player.health_changed.connect(hud.update_health)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
