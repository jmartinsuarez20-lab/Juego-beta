extends Area2D

var speed = 800.0
var direction = Vector2.ZERO
var damage = 10

func _ready():
	# Connect the signals
	$VisibleOnScreenNotifier2D.screen_exited.connect(queue_free)
	self.body_entered.connect(_on_body_entered)

func _physics_process(delta):
	position += direction * speed * delta

func _on_body_entered(body):
	if body.has_method("take_damage"):
		body.take_damage(damage)

	# The bullet should be destroyed on impact with any physics body,
	# except for itself or other bullets (which are areas, not bodies).
	# This implementation will cause the bullet to be destroyed when hitting a player.
	if body != self:
		queue_free()
