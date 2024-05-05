extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready():	
	
	# Lower all volume
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), -30)
		
	# Transparency:
	# Project settings -> Window/Advanced -> Transparency + per pixel transparency + borderless
	get_viewport().transparent_bg = true
	

func _process(delta):
	pass

func _input(event):
	if  event is InputEventKey and event.keycode == KEY_ESCAPE:
		get_tree().quit()
