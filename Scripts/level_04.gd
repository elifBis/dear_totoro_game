extends Node2D

@onready var player: Node2D = $Player
@onready var return_point: Marker2D = $ReturnPoint
@onready var spawn_point: Marker2D = $Level/SpawnPoint
@onready var tree_trigger: Area2D = $Area2D

func _ready() -> void:
	# Karanlık evrenden dönüldüyse kütüğün yanından devam et, kütük bir daha içeri çekmesin
	if GameManager.shadow_completed:
		tree_trigger.monitoring = false
		player.global_position = return_point.global_position
		spawn_point.global_position = return_point.global_position
		$Dusk.hide()
		$Fireflies.emitting = true
