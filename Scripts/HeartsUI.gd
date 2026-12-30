extends HBoxContainer

# Sol üstteki can göstergesi.
@export var full_heart: Texture2D
@export var empty_heart: Texture2D

func _ready():
	GameManager.lives_changed.connect(_refresh)
	_refresh()

func _refresh():
	for i in get_child_count():
		var heart: TextureRect = get_child(i)
		heart.texture = full_heart if i < GameManager.lives else empty_heart
		# Başlangıçtaki 3 kalp hep görünür, fazlası toplandıkça eklenir.
		heart.visible = i < max(GameManager.START_LIVES, GameManager.lives)
