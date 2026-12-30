extends Node2D

@export var projectile_scene: PackedScene
@export var shoot_direction: Vector2 = Vector2.LEFT
@export var spawn_point: Marker2D

@onready var shoot_point: Marker2D = $ShootPoint
@onready var shoot_timer: Timer = $ShootTimer

func _ready() -> void:
	if spawn_point == null:
		spawn_point = get_tree().current_scene.find_child("SpawnPoint", true, false) as Marker2D
	shoot_timer.timeout.connect(_on_shoot_timer_timeout)

func _on_shoot_timer_timeout() -> void:
	if projectile_scene == null:
		return
	var projectile = projectile_scene.instantiate()
	get_tree().current_scene.add_child(projectile)
	projectile.global_position = shoot_point.global_position
	projectile.direction = shoot_direction.normalized()
	if "spawn_point" in projectile and spawn_point != null:
		projectile.spawn_point = spawn_point
