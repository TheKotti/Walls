extends Node

# This stuff is added to Project Settings -> Autoload

enum ITEM_TYPE {PICKAXE, TORCH}
enum BREAKWALL_TYPE {WALL, RUBBLE}

# Progression related flags and such
var magic_vector = Vector2(640, 300)
var room_margin = 8
var dungeon_revealed = false
var items_received: Array[ITEM_TYPE] = []
var deleted_things: Array[String] = []

# Debug settings
var show_dungeon_when_oob = false

# References to core nodes that make the game work at all
var camera: Camera2D
var main_node: Node2D
var subviewport: SubViewport
var temp_dungeon: Node2D
var last_room: Area2D:
	get:
		return last_room
	set(value):
		#print(value.position)
		last_room = value
		
		if main_node.name == 'DungeonLevel' || main_node.name == 'DesertLevel':
			camera.set_limits(value)
			
		elif main_node.name == 'MovingDungeonLevel':
			var viewport_container: SubViewportContainer = main_node.find_child('SubViewportContainer')
			
			var room_size = value.get_child(0).shape.size
			var viewport = viewport_container.get_child(0)
			viewport.size = room_size + Vector2(room_margin * 2, room_margin * 2)
			print(room_size)
			print(viewport.size)
			
			var tween = get_tree().create_tween()
			tween.set_ease(Tween.EASE_OUT)
			tween.set_trans(Tween.TRANS_EXPO)
			tween.tween_property(viewport_container, "position", value.position + magic_vector, 0.5)

			camera.set_limits(value)


func _ready():
	
	# Lower all volume
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), -30)
		
	# Transparency:
	# Project settings -> Window/Advanced -> Transparency + per pixel transparency + borderless
	get_viewport().transparent_bg = true

func _input(event):
	if event is InputEventKey:
		if event.keycode == KEY_ESCAPE:
			get_tree().quit()
		elif event.keycode == KEY_1:
			get_tree().change_scene_to_file("res://Levels/DesertLevel/desert_level.tscn")
		elif event.keycode == KEY_2:
			get_tree().change_scene_to_file("res://Levels/DungeonLevel/dungeon_level.tscn")
		elif event.keycode == KEY_3:
			get_tree().change_scene_to_file("res://Levels/MovingDungeonLevel/moving_dungeon_level.tscn")
		elif event.keycode == KEY_4:
			get_tree().change_scene_to_file("res://Levels/StaircaseLevel/staircase_level.tscn")
