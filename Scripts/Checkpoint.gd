extends Area2D

# Fener: yanınca oyuncu ölünce buradan devam eder.
@export var lit_texture: Texture2D
var lit := false

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if lit or !body.is_in_group("Player"):
		return
	lit = true
	$Sprite2D.texture = lit_texture
	$Glow.show()
	AudioManager.lantern_sfx.play()
	# Oyuncunun merkezi ayağının 14 px altında
	body.spawn_point.global_position = global_position + Vector2(4, 10)
