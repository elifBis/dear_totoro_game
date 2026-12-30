extends Area2D

@export var next_scene: PackedScene
# Sadece karanlık evrenin kapısında açık
@export var finishes_shadow_realm := false

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if next_scene == null or not body.is_in_group("Player") or not body.movement_enabled:
		return
	if finishes_shadow_realm:
		GameManager.shadow_completed = true
	body.movement_enabled = false
	AudioManager.level_complete_sfx.play()
	SceneTransition.load_scene(next_scene)
