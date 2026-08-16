extends Node2D

@export var enemy_scene: PackedScene
@onready var enemy_spawner: Timer = $EnemySpawner
@onready var countdown: Timer = $Countdown
@onready var timer_label: Label = $CanvasLayer/TimerLabel
@onready var game_over_menu: CanvasLayer = $GameOverMenu
@onready var pause_menu: CanvasLayer = $PauseMenu

var paused := false
var time_left := 20
var game_over := false


func _ready():
	randomize()

	timer_label.text = str(time_left)

	enemy_spawner.timeout.connect(spawn_enemy)
	countdown.timeout.connect(_on_countdown_timeout)

	game_over_menu.visible = false


func spawn_enemy():
	if game_over:
		return

	var enemy = enemy_scene.instantiate()

	var screen = get_viewport_rect().size

	enemy.position = Vector2(
		screen.x + 80,
		randi_range(80, int(screen.y - 80))
	)

	enemy.enemy_killed.connect(_on_enemy_killed)

	add_child(enemy)


func _on_enemy_killed():
	if game_over:
		return

	time_left += 3
	timer_label.text = str(time_left)


func _on_countdown_timeout():
	if game_over:
		return

	time_left -= 1
	timer_label.text = str(time_left)

	if time_left <= 0:
		show_game_over()


func show_game_over():
	game_over = true

	enemy_spawner.stop()
	countdown.stop()

	get_tree().paused = true

	game_over_menu.visible = true


func _on_retry_button_pressed():
	print("Retry")
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/controls.tscn")

func _on_main_menu_button_pressed():
	print("Works")
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
	
func _unhandled_input(event):
	if event.is_action_pressed("esc"):
		toggle_pause()

func toggle_pause():
	if game_over:
		return

	paused = !paused

	get_tree().paused = paused

	pause_menu.visible = paused
	
func _on_resume_button_pressed():
	paused = false
	get_tree().paused = false
	pause_menu.visible = false
	
func _on_pause_main_menu_button_pressed():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
