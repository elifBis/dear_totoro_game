# This script is an autoload, that can be accessed from any other script!

extends Node

@onready var background_music = $AudioStreamPlayer
@onready var jump_sfx = $JumpSfx
@onready var coin_pickup_sfx = $CoinPickup
@onready var death_sfx = $DeathSfx
@onready var respawn_sfx = $RespawnSfx
@onready var level_complete_sfx = $LevelCompleteSfx
@onready var heart_sfx = $HeartSfx
@onready var lantern_sfx = $LanternSfx
@onready var portal_sfx = $PortalSfx
@onready var menu_click_sfx = $MenuClickSfx
