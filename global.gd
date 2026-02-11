extends Node

# This stuff is added to Project Settings -> Autoload

# Progression related flags and such
var magic_vector = Vector2(640, 300)
var current_room_position = Vector2(0,0)
var current_view_position = Vector2(640,300)
var room_margin = 8
var dungeon_revealed = false
var items_received: Array[Enums.ITEM_TYPE] = []
var selected_item: Enums.ITEM_TYPE = Enums.ITEM_TYPE.NOTHING
var deleted_things: Array[String] = []
var is_inbounds = true
var camera_state = Enums.CAMERA_STATE.CENTER
var music_player: AudioStreamPlayer = AudioStreamPlayer.new()

# Debug settings
var show_dungeon_when_oob = false

# References to core nodes that make the game work at all
var camera: CustomCamera

var music = preload("res://assets/sfx/indreams.mp3")

func _ready():
	# Lower all volume
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), -20)
	add_child(music_player)
	music_player.finished.connect(play_music)
	music_player.stream = music
	music_player.play()
		
	# Transparency:
	# Project settings -> Window/Advanced -> Transparency + per pixel transparency + borderless
	get_viewport().transparent_bg = true
	
func play_music():
	music_player.play()

func _input(event):
	if event is InputEventKey and event.is_pressed() and not event.is_echo():
		# EXIT GAME
		if event.keycode == KEY_ESCAPE:
			get_tree().quit()

		# CHANGE LEVEL
		elif event.keycode == KEY_1:
			get_tree().change_scene_to_file("res://Levels/DesertLevel/desert_level.tscn")
		elif event.keycode == KEY_2:
			get_tree().change_scene_to_file("res://Levels/DungeonLevel/dungeon_level.tscn")
		elif event.keycode == KEY_3:
			get_tree().change_scene_to_file("res://Levels/MovingDungeonLevel/moving_dungeon_level.tscn")
		elif event.keycode == KEY_4:
			get_tree().change_scene_to_file("res://Levels/StaircaseLevel/staircase_level.tscn")
		elif event.keycode == KEY_5:
			get_tree().change_scene_to_file("res://Levels/MixedDungeonLevel/mixed_dungeon_level.tscn")
		elif event.keycode == KEY_6:
			get_tree().change_scene_to_file("res://Levels/PuzzleLevel/puzzle_level.tscn")
