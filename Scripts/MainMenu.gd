extends Control

@export_file("*.tscn") var first_level := "res://Scenes/Levels/cutscene_intro.tscn"

func _ready():
	%StartButton.pressed.connect(_on_start_pressed)
	%QuitButton.pressed.connect(_on_quit_pressed)
	%StartButton.grab_focus() # Enter ile de başlatılabilsin
	%QuitButton.visible = !OS.has_feature("web") # Tarayıcıda oyunu kapatmak bir işe yaramaz

func _on_start_pressed():
	AudioManager.menu_click_sfx.play()
	GameManager.reset_game()
	SceneTransition.load_path(first_level)

func _on_quit_pressed():
	get_tree().quit()
