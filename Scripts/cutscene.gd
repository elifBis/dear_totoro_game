extends Node2D

# Bütün ara sahneler bu script'i kullanır: video biter ya da geçilirse sıradaki sahne açılır.
@export_file("*.tscn") var next_scene := ""
@export var is_ending := false # Final videosunda açık: "Oyun Bitti!" yazar, oyunu sıfırlar

@onready var video: VideoStreamPlayer = $VideoStreamPlayer
var done := false

func _ready():
	# Videoların kendi sesi var, oyun müziği o sırada sussun
	AudioManager.background_music.stream_paused = true
	video.finished.connect(_go_next)
	video.play()

func _unhandled_input(event):
	var skip: bool = event.is_action_pressed("Jump") or event.is_action_pressed("ui_accept") or event.is_action_pressed("ui_cancel")
	if skip or (event is InputEventMouseButton and event.pressed):
		get_viewport().set_input_as_handled()
		_go_next()

func _go_next():
	if done:
		return
	done = true
	$SkipLabel.hide()
	if is_ending:
		video.hide()
		$EndLabel.show()
		await get_tree().create_timer(2.5).timeout
		GameManager.reset_game()
	SceneTransition.load_path(next_scene)

func _exit_tree():
	AudioManager.background_music.stream_paused = false
