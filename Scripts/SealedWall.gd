extends StaticBody2D

# Mühürlü taş duvar: Karanlık evren bitene kadar yolu kapatır.
func _ready():
	if GameManager.shadow_completed:
		queue_free()
		return
	$Label.modulate.a = 0
	$Hint.body_entered.connect(_fade_label.bind(1.0))
	$Hint.body_exited.connect(_fade_label.bind(0.0))

func _fade_label(body, alpha):
	if body.is_in_group("Player") and is_inside_tree():
		create_tween().tween_property($Label, "modulate:a", alpha, 0.25)
