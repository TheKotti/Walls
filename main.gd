extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready():	
	Global.main_node = self
	
	# Lower all volume
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), -30)
		
	# Transparency:
	# Project settings -> Window/Advanced -> Transparency + per pixel transparency + borderless
	get_viewport().transparent_bg = true
	

func _process(delta):
	pass
#	if Global.visible_player:
#		print(Global.visible_player.global_position)

func _input(event):
	if  event is InputEventKey and event.keycode == KEY_ESCAPE:
		get_tree().quit()

func darken_screen():
	$FullScreen.visible = true
	self.set_modulate(Color(0,0,0,1))

func lighten_screen():
	$FullScreen.visible = false
	self.set_modulate(Color(1,1,1,1))
	
func flash_darkness():
	darken_screen()
	await get_tree().create_timer(2.0).timeout
	lighten_screen()
