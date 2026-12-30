extends AnimatableBody2D

# Hareketli tabla: başladığı yer ile "move_offset" kadar ötesi arasında gidip gelir.
@export var move_offset := Vector2(256, 0)
@export var duration := 2.5 # Tek yön süresi (saniye)
@export var wait_time := 0.6 # Uçlarda bekleme

func _ready():
	var start = position
	var tween = create_tween().set_loops().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(self, "position", start + move_offset, duration).set_delay(wait_time)
	tween.tween_property(self, "position", start, duration).set_delay(wait_time)
