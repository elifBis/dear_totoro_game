extends Area2D

# Gidip gelen tehlike (is topu, inip kalkan taş). Dokununca can götürür.
@export var move_offset := Vector2(0, 200)
@export var go_time := 1.2 # Gidiş süresi (kısa olursa taş gibi hızla iner)
@export var back_time := 1.2 # Dönüş süresi
@export var wait_start := 0.2 # Başlangıç noktasında bekleme
@export var wait_end := 0.2 # Uçta bekleme
@export var start_delay := 0.0 # Yan yana olanlar aynı anda hareket etmesin diye

func _ready():
	if start_delay > 0:
		await get_tree().create_timer(start_delay, false).timeout
	var start = position
	var tween = create_tween().set_loops().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS).set_trans(Tween.TRANS_SINE)
	tween.tween_property(self, "position", start + move_offset, go_time).set_delay(wait_start)
	tween.tween_property(self, "position", start, back_time).set_delay(wait_end)

func _physics_process(_delta):
	for body in get_overlapping_bodies():
		if body.is_in_group("Player"):
			body.hurt()
