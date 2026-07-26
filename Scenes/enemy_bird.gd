extends CharacterBody2D

signal enemy_killed

@export var speed := 350.0

func _ready():
	add_to_group("enemy")

func _physics_process(delta):
	position.x -= speed * delta

func die():
	enemy_killed.emit()
	queue_free()
