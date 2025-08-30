extends CanvasLayer

@onready var health_label = $HealthLabel

func update_health(health):
	health_label.text = "Health: %s" % health
