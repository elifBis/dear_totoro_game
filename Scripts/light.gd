extends Area2D

@export var speed: float = 350.0
@export var lifetime: float = 7.0
var direction: Vector2 = Vector2.LEFT
var spawn_point: Marker2D

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	get_tree().create_timer(lifetime).timeout.connect(queue_free)

func _physics_process(delta: float) -> void:
	position += direction * speed * delta

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") or body.name == "Player":
		body.hurt()
		queue_free()
	elif body is TileMapLayer or body is StaticBody2D:
		queue_free()

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
