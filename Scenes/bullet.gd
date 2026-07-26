extends Area2D

@export var speed := 800.0

func _ready():
	add_to_group("bullet")

func _physics_process(delta):
	position.x += speed * delta

func _on_body_entered(body):
	if body.is_in_group("enemy"):
		body.die()
		queue_free()

func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free()
