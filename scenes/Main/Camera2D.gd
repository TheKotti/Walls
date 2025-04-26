class_name CustomCamera extends Camera2D

# Called when the node enters the scene tree for the first time.
func _ready():
	Global.camera = self
	
	# Prevent weird scrolling when launching the game
	await get_tree().create_timer(0.1).timeout
	self.position_smoothing_enabled = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	#print(Global.last_room)
	pass

# THIS WORKS
func move_camera_center(target_room):
	var rect_size = target_room.get_node('CollisionShape2D').get_shape().get_size()
	
	print("")
	print("STILL CAMERA: target room pos / global current camera pos / target+current pos")
	print(target_room.position)
	print(Global.current_camera_position)
	print(target_room.position + Global.current_camera_position)
	
	var left = target_room.position.x
	var top = target_room.position.y
	var right = left + (rect_size.x + Global.room_margin * 2)
	var bottom = top + (rect_size.y + Global.room_margin * 2)
	
	self.set_limit(SIDE_LEFT, left)
	self.set_limit(SIDE_TOP, top)
	self.set_limit(SIDE_RIGHT, right)
	self.set_limit(SIDE_BOTTOM, bottom)
	
	# Probably wrong? Need to set this correctly and use in the window move
	Global.current_camera_position = target_room.position + Global.magic_vector
	
# THIS DOESN'T ALWAYS WORK
func move_camera_window(target_room, main_node):
	var viewport_container: SubViewportContainer = main_node.find_child('SubViewportContainer')
	
	var room_size = target_room.get_child(0).shape.size
	var viewport = viewport_container.get_child(0)
	viewport.size = room_size + Vector2(Global.room_margin * 2, Global.room_margin * 2)
	
	var target_pos = target_room.position + Global.current_camera_position
	
	print("")
	print("MOVING CAMERA: target room pos / global current camera pos / target+current pos")
	print(target_room.position)
	print(Global.current_camera_position)
	print(target_pos)
	
	var tween = get_tree().create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_EXPO)
	tween.tween_property(viewport_container, "position", target_pos, 0.5)

	var rect_size = target_room.get_node('CollisionShape2D').get_shape().get_size()
	
	var left = target_room.position.x - Global.current_camera_position.x + Global.magic_vector.x
	var top = target_room.position.y - Global.current_camera_position.y + Global.magic_vector.y
	var right = left + (rect_size.x + Global.room_margin * 2)
	var bottom = top + (rect_size.y + Global.room_margin * 2)
	
	self.set_limit(SIDE_LEFT, left)
	self.set_limit(SIDE_TOP, top)
	self.set_limit(SIDE_RIGHT, right)
	self.set_limit(SIDE_BOTTOM, bottom)
	
