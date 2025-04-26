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

func set_limits(area: Area2D):
	var rect_size = area.get_node('CollisionShape2D').get_shape().get_size()
	
	#print(area.position)
	#print(rect_size)
	#print(area.transform)
	
	var left = area.position.x - Global.current_camera_position.x + Global.magic_vector.x
	var top = area.position.y - Global.current_camera_position.y + Global.magic_vector.y
	var right = left + (rect_size.x + Global.room_margin * 2)
	var bottom = top + (rect_size.y + Global.room_margin * 2)
	
	self.set_limit(SIDE_LEFT, left)
	self.set_limit(SIDE_TOP, top)
	self.set_limit(SIDE_RIGHT, right)
	self.set_limit(SIDE_BOTTOM, bottom)

func move_camera_center(target_room):
	set_limits(target_room)
	
func move_camera_window(target_room, main_node):
	var viewport_container: SubViewportContainer = main_node.find_child('SubViewportContainer')
			
	var room_size = target_room.get_child(0).shape.size
	var viewport = viewport_container.get_child(0)
	viewport.size = room_size + Vector2(Global.room_margin * 2, Global.room_margin * 2)
	
	var target_pos = target_room.position + Global.magic_vector
	
	print(target_pos)
	
	var tween = get_tree().create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_EXPO)
	tween.tween_property(viewport_container, "position", target_room.position + Global.magic_vector, 0.5)

	self.set_limits(target_room)
