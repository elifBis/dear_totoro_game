# This script is an autoload, that can be accessed from any other script!

extends Node2D

signal lives_changed

const START_LIVES := 3
const MAX_LIVES := 5

var score : int = 0
var lives : int = START_LIVES
# Karanlık evren bitince true olur, 4. level buna göre açılır
var shadow_completed : bool = false

var score_at_level_start : int = 0

func _ready():
	get_tree().scene_changed.connect(_on_scene_changed)

func _on_scene_changed():
	score_at_level_start = score

# Can doluysa false döner
func add_life() -> bool:
	if lives >= MAX_LIVES:
		return false
	lives += 1
	lives_changed.emit()
	return true

func lose_life():
	lives -= 1
	lives_changed.emit()

# Yeni oyun: her şey sıfırlanır
func reset_game():
	score = 0
	lives = START_LIVES
	shadow_completed = false
	score_at_level_start = 0

# Canlar bitince level baştan başlar
func restart_level():
	lives = START_LIVES
	score = score_at_level_start
	SceneTransition.load_path(get_tree().current_scene.scene_file_path)

# Adds 1 to score variable
func add_score():
	score += 1

# Loads next level
func load_next_level(next_scene : PackedScene):
	get_tree().change_scene_to_packed(next_scene)
