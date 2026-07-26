extends CharacterBody2D

@export var bullet_scene: PackedScene

const GRAVITY := 1200.0
const FLAP := -420.0
const MAX_FALL_SPEED := 700.0

var dead := false

func _physics_process(delta):
	if dead:
		return

	velocity.y += GRAVITY * delta
	velocity.y = min(velocity.y, MAX_FALL_SPEED)

	if Input.is_action_just_pressed("shoot"):
		shoot()

	if Input.is_action_just_pressed("flap"):
		velocity.y = FLAP

	rotation = lerp_angle(
		rotation,
		deg_to_rad(clamp(velocity.y / 8.0, -30.0, 90.0)),
		0.15
	)

	move_and_slide()

	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)

		if collision.get_collider() is StaticBody2D:
			die()

func die():
	dead = true
	print("Game Over")

func shoot():
	if bullet_scene == null:
		return

	var bullet = bullet_scene.instantiate()
	bullet.global_position = global_position + Vector2(30, 0)
	get_parent().add_child(bullet)
