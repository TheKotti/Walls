extends Node2D

var last_room: Area2D:
	get:
		return last_room
	set(value):
		last_room = value
		if Global.camera_state == Enums.CAMERA_STATE.CENTER:
			Global.camera.move_camera_center(value)
		elif Global.camera_state == Enums.CAMERA_STATE.MOVING:
			Global.camera.move_camera_window(value, self)

# Called when the node enters the scene tree for the first time.
func _ready():
	Events.room_entered.connect(handle_room_change)
	
	var subviewport = %SubViewport
	subviewport.disable_mouse_passthrough()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass

func handle_room_change(area):
	last_room = area
