# This script is an autoload, that can be accessed from any other script!

extends CanvasLayer

@onready var scene_transition_anim = $SceneTransitionAnim
@onready var dissolve_rect = $DissolveRect

# Scene Transition can be changed from the inspector (fade or scale)
enum state {FADE, SCALE}
@export var transition_type : state

var busy := false

func _ready():
	dissolve_rect.hide()

# Kapılar bunu kullanır: SceneTransition.load_scene(hedef_sahne)
func load_scene(target_scene: PackedScene):
	load_path(target_scene.resource_path)

# Dosya yoluyla geçiş: ekran kararır, sahne değişir, ekran açılır
func load_path(path: String):
	if busy:
		return
	busy = true
	var animation_name = "fade" if transition_type == state.FADE else "scale"
	scene_transition_anim.play(animation_name)
	await scene_transition_anim.animation_finished
	get_tree().change_scene_to_file(path)
	await get_tree().scene_changed
	busy = false
	scene_transition_anim.play_backwards(animation_name)
