extends Area2D

@export var cutscene_scene: PackedScene
var _triggered: bool = false

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if _triggered:
		return
	if body.is_in_group("player") or body.name == "Player":
		_triggered = true
		if cutscene_scene != null:
			get_tree().change_scene_to_packed.call_deferred(cutscene_scene)
