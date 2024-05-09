extends Node

# This stuff is added to Project Settings -> Autoload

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
		
		if main_node.name == 'DungeonLevel':
			camera.set_limits(value)
			
		elif main_node.name == 'MovingDungeonLevel':
			var viewport_container: SubViewportContainer = main_node.find_child('SubViewportContainer')
			var viewport: SubViewport = viewport_container.find_child('SubViewport')
			var player = viewport.find_child('VisiblePlayer')
			var dungeon = viewport.find_child('VisibleDungeon')
			viewport_container.position = value.position + magic_vector

			camera.set_limits(value)

# Progression related flags and such
var magic_vector = Vector2(640, 300)
var dungeon_revealed = false
var has_pickaxe = false
var deleted_things: Array[String] = []

func _ready():
	
	# Lower all volume
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), -30)
		
	# Transparency:
	# Project settings -> Window/Advanced -> Transparency + per pixel transparency + borderless
	get_viewport().transparent_bg = true

func _input(event):
	if event is InputEventKey and event.keycode == KEY_ESCAPE:
		get_tree().quit()
