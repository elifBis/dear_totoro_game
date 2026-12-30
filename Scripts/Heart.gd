extends Area2D

# Toplanınca 1 can verir. Canlar doluysa yerinde kalır.
@export var amplitude := 4
@export var frequency := 5

var time_passed := 0.0
var initial_y := 0.0

func _ready():
	initial_y = position.y
	body_entered.connect(_on_body_entered)

func _process(delta):
	time_passed += delta
	position.y = initial_y + amplitude * sin(frequency * time_passed)

func _on_body_entered(body):
	if body.is_in_group("Player") and GameManager.add_life():
		set_deferred("monitoring", false)
		AudioManager.heart_sfx.play()
		var tween = create_tween()
		tween.tween_property(self, "scale", Vector2.ZERO, 0.1)
		await tween.finished
		queue_free()
