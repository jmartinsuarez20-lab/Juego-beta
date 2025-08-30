extends CharacterBody2D

signal health_changed(health)

@export var speed = 300.0
@export var health = 100.0
var bullet_scene = preload("res://Bullet.tscn")

func _ready():
	health_changed.emit(health)

func _physics_process(delta):
	# Player movement
	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direction * speed
	move_and_slide()

	# Player rotation to look at mouse
	look_at(get_global_mouse_position())

func _unhandled_input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		fire()

func fire():
	var bullet = bullet_scene.instantiate()
	bullet.position = global_position
	bullet.rotation = rotation
	bullet.direction = Vector2.RIGHT.rotated(rotation)
	# Add the bullet to the main scene, not as a child of the player
	get_parent().add_child(bullet)

func take_damage(amount):
	health -= amount
	health_changed.emit(health)
	if health <= 0:
		queue_free()
