extends Node2D

var player
var last_room: Area2D:
	get:
		return last_room
	set(value):
		last_room = value
		Global.camera.move_camera_window(value, self)

# Called when the node enters the scene tree for the first time.
func _ready():
	player = %Player
	
	Events.room_entered.connect(handle_room_change)
	
	var subviewport = %SubViewport
	subviewport.disable_mouse_passthrough()
	
	await get_tree().create_timer(0.2).timeout
	Global.camera.position_smoothing_enabled = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass

func handle_room_change(area):
	last_room = area
