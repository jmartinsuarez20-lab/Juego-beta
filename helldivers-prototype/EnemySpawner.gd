extends Node

@export var enemy_scene: PackedScene
@onready var timer = $Timer

# The area around the player where enemies should not spawn.
@export var safe_radius = 600
# The maximum distance from the player where enemies can spawn.
@export var spawn_radius = 800

func _ready():
	timer.timeout.connect(_on_timer_timeout)

func _on_timer_timeout():
	# Get the player node
	var player = get_tree().get_first_node_in_group("players")
	if not player:
		return # No player, no spawn

	# Calculate a random spawn position
	var angle = randf_range(0, 2 * PI)
	var distance = randf_range(safe_radius, spawn_radius)
	var spawn_position = player.global_position + Vector2(cos(angle), sin(angle)) * distance

	# Instantiate the enemy
	var enemy = enemy_scene.instantiate()
	enemy.global_position = spawn_position

	# Add the enemy to the main scene tree
	get_parent().add_child(enemy)
