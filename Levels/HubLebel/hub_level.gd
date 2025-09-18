extends Node2D

var last_room: Area2D:
	get:
		return last_room
	set(value):
		if value != last_room:
			last_room = value
			Global.camera.move_camera_center(value)

# Called when the node enters the scene tree for the first time.
func _ready():
	var subviewport = %SubViewport
	subviewport.enable_mouse_passthrough()
	Events.room_entered.connect(handle_room_change)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass

func handle_room_change(area):
	last_room = area
