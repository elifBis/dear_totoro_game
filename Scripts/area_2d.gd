extends Area2D

@export var cutscene_scene: PackedScene
var _triggered: bool = false

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if _triggered:
		return
	if body.is_in_group("player") or body.name == "Player":
		if cutscene_scene == null:
			# Ara sahne atanmadıysa burası sudur, can götürür
			body.hurt()
		else:
			_triggered = true
			body.movement_enabled = false
			AudioManager.portal_sfx.play()
			SceneTransition.load_scene(cutscene_scene)
