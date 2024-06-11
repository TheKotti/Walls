extends Node

# This stuff is added to Project Settings -> Autoload

enum ITEM_TYPE {PICKAXE, TORCH}
enum BREAKWALL_TYPE {WALL, RUBBLE}
enum CAMERA_STATE {CENTER, MOVING}

# Progression related flags and such
var magic_vector = Vector2(640, 300)
var room_margin = 8
var dungeon_revealed = false
var items_received: Array[ITEM_TYPE] = []
var deleted_things: Array[String] = []
var is_inbounds = true

# Debug settings
var show_dungeon_when_oob = false
var camera_state = CAMERA_STATE.CENTER

# References to core nodes that make the game work at all
var camera: Camera2D

func _ready():
	
	# Lower all volume
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), -30)
		
	# Transparency:
	# Project settings -> Window/Advanced -> Transparency + per pixel transparency + borderless
	get_viewport().transparent_bg = true

func _input(event):
	if event is InputEventKey and event.is_pressed() and not event.is_echo():
		# EXIT GAME
		if event.keycode == KEY_ESCAPE:
			get_tree().quit()
			
		# TOGGLE CAMERA BEHAVIOUR
		elif event.keycode == KEY_Q:
			camera_state = (camera_state + 1) as CAMERA_STATE
			if camera_state == CAMERA_STATE.size():
				camera_state = 0 as CAMERA_STATE
			print(camera_state)
		
		# CHANGE LEVEL
		elif event.keycode == KEY_1:
			get_tree().change_scene_to_file("res://Levels/DesertLevel/desert_level.tscn")
		elif event.keycode == KEY_2:
			get_tree().change_scene_to_file("res://Levels/DungeonLevel/dungeon_level.tscn")
		elif event.keycode == KEY_3:
			get_tree().change_scene_to_file("res://Levels/MovingDungeonLevel/moving_dungeon_level.tscn")
		elif event.keycode == KEY_4:
			get_tree().change_scene_to_file("res://Levels/StaircaseLevel/staircase_level.tscn")
