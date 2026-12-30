extends CharacterBody2D

# --------- VARIABLES ---------- #

@export var move_speed : float = 400
@export var jump_force : float = 700
@export var gravity : float = 30
@export var max_jump_count : int = 2
var jump_count : int = 2

@export_group("Jump Feel")
@export var coyote_time : float = 0.1 # Platformdan çıktıktan sonra zıplayabilme payı
@export var jump_buffer : float = 0.12 # Yere değmeden az önce basılan zıplamayı hatırlar
@export var jump_cut : float = 0.5 # Tuş erken bırakılınca zıplama kısalır
var coyote_left : float = 0.0
var buffer_left : float = 0.0
var was_on_floor : bool = true

@export_group("Toggle Functions") # Double jump feature is disable by default (Can be toggled from inspector)
@export var double_jump : = false

var is_grounded : bool = false
var movement_enabled : bool = true
var invincible : bool = false # Yeniden doğunca kısa süre hasar almaz

@onready var player_sprite = $AnimatedSprite2D
@onready var spawn_point = %SpawnPoint
@onready var particle_trails = $ParticleTrails
@onready var death_particles = $DeathParticles
@onready var trap_detector = $Collision

# --------- BUILT-IN FUNCTIONS ---------- #

func _physics_process(delta):
	coyote_left = coyote_time if is_on_floor() else coyote_left - delta
	buffer_left -= delta
	movement()
	check_traps()

func _process(_delta):
	player_animations()
	flip_player()
	
# --------- CUSTOM FUNCTIONS ---------- #

# <-- Player Movement Code -->
func movement():
	# Gravity
	if !is_on_floor():
		velocity.y = min(velocity.y + gravity, 1000)
	elif is_on_floor():
		jump_count = max_jump_count
	
	handle_jumping()
	
	# Move Player
	var inputAxis = 0.0
	if movement_enabled:
		inputAxis = Input.get_axis("Left", "Right")
	velocity.x = inputAxis * move_speed
	move_and_slide()
	if is_on_floor() and !was_on_floor and movement_enabled:
		squash(Vector2(1.15, 0.85)) # Yere inme efekti
	was_on_floor = is_on_floor()

# Handles jumping functionality (double jump or single jump, can be toggled from inspector)
func handle_jumping():
	if !movement_enabled:
		return
	if Input.is_action_just_pressed("Jump"):
		buffer_left = jump_buffer
	if buffer_left > 0:
		if coyote_left > 0 and !double_jump:
			jump()
		elif double_jump and jump_count > 0:
			jump()
			jump_count -= 1
	if Input.is_action_just_released("Jump") and velocity.y < 0:
		velocity.y *= jump_cut

# Player jump
func jump():
	buffer_left = 0
	coyote_left = 0
	squash(Vector2(0.8, 1.2))
	AudioManager.jump_sfx.play()
	velocity.y = -jump_force

# Handle Player Animations
func player_animations():
	particle_trails.emitting = false
	
	if is_on_floor():
		if abs(velocity.x) > 0:
			particle_trails.emitting = true
			player_sprite.play("Walk", 1.5)
		else:
			player_sprite.play("Idle")
	else:
		player_sprite.play("Jump")

# Flip player sprite based on X velocity
func flip_player():
	if velocity.x < 0: 
		player_sprite.flip_h = true
	elif velocity.x > 0:
		player_sprite.flip_h = false

# Tween Animations
func death_tween():
	movement_enabled = false
	var tween = create_tween()
	tween.tween_property(player_sprite, "scale", Vector2.ZERO, 0.15)
	tween.parallel().tween_property(player_sprite, "position", Vector2.ZERO, 0.15)
	await tween.finished
	if GameManager.lives <= 0:
		GameManager.restart_level()
		return
	velocity = Vector2.ZERO
	global_position = spawn_point.global_position
	await get_tree().create_timer(0.3).timeout
	movement_enabled = true
	invincible = true
	AudioManager.respawn_sfx.play()
	respawn_tween()
	await get_tree().create_timer(1.0).timeout
	invincible = false

func respawn_tween():
	var tween = create_tween()
	tween.stop(); tween.play()
	tween.tween_property(player_sprite, "scale", Vector2.ONE, 0.15) 
	tween.parallel().tween_property(player_sprite, "position", Vector2(0,-48), 0.15)

# Sadece görsel esner. Oyuncunun kendisi esnerse kamera da titriyor.
func squash(amount: Vector2):
	var tween = create_tween()
	tween.tween_property(player_sprite, "scale", amount, 0.07)
	tween.tween_property(player_sprite, "scale", Vector2.ONE, 0.12)

# --------- DAMAGE ---------- #

# Yükselmiş dikene değiyorsa hasar alır (yere inmiş diken zarar vermez)
func check_traps():
	for body in trap_detector.get_overlapping_bodies():
		if body.is_in_group("Traps") and body.position.y < -3:
			hurt()
			return

# Bir can götürür. Can kaldıysa SpawnPoint'e döner, bittiyse level baştan başlar
func hurt():
	if !movement_enabled or invincible:
		return
	AudioManager.death_sfx.play()
	death_particles.emitting = true
	GameManager.lose_life()
	death_tween()
