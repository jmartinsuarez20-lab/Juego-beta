extends CharacterBody2D

@export var speed = 150.0
@export var health = 50.0

func _physics_process(delta):
	var closest_player = find_closest_player()
	if closest_player:
		var direction_to_player = (closest_player.global_position - global_position).normalized()
		velocity = direction_to_player * speed
		move_and_slide()

func find_closest_player():
	var players = get_tree().get_nodes_in_group("players")
	var closest_player = null
	var min_distance = INF # Infinite distance

	for p in players:
		var distance = global_position.distance_to(p.global_position)
		if distance < min_distance:
			min_distance = distance
			closest_player = p

	return closest_player

func take_damage(amount):
	health -= amount
	if health <= 0:
		queue_free()
