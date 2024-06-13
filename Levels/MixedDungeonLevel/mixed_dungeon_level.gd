extends Node2D

var camera_state = Enums.CAMERA_STATE.CENTER

var last_room: Area2D:
	get:
		return last_room
	set(value):
		last_room = value
		if camera_state == Enums.CAMERA_STATE.CENTER:
			Global.camera.move_camera_center(value)
		elif camera_state == Enums.CAMERA_STATE.MOVING:
			Global.camera.move_camera_window(value, self)

# Called when the node enters the scene tree for the first time.
func _ready():
	Events.room_entered.connect(handle_room_change)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass

func handle_room_change(area):
	last_room = area

func _input(event):
	if event is InputEventKey and event.is_pressed() and not event.is_echo():
	# TOGGLE CAMERA BEHAVIOUR
		if event.keycode == KEY_Q:
			camera_state = (camera_state + 1) as Enums.CAMERA_STATE
			if camera_state == Enums.CAMERA_STATE.size():
				camera_state = 0 as Enums.CAMERA_STATE
			print(camera_state)
			
			if camera_state == Enums.CAMERA_STATE.CENTER:
				Global.camera.position_smoothing_enabled = true
			elif camera_state == Enums.CAMERA_STATE.MOVING:
				Global.camera.position_smoothing_enabled = false
		
