extends Camera2D


# Called when the node enters the scene tree for the first time.
func _ready():
	Global.camera = self
	
	# Prevent weird scrolling when launching the game
	await get_tree().create_timer(0.1).timeout
	self.position_smoothing_enabled = true
	
	if Global.main_node.name == 'MovingDungeonLevel':
		self.position_smoothing_enabled = false
	elif Global.main_node.name == 'StaircaseLevel':
		self.position_smoothing_speed = 40

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	#print(Global.last_room)
	pass

func set_limits(area: Area2D):
	var rect_size = area.get_node('CollisionShape2D').get_shape().get_size()
	var margin_size = 8
	
#	print(area.position)
#	print(rect_size)
#	print(area.transform)
	
	var left = area.position.x
	var top = area.position.y
	var right = left + (rect_size.x + margin_size * 2)
	var bottom = top + (rect_size.y + margin_size * 2)
	
	
	self.set_limit(SIDE_LEFT, left)
	self.set_limit(SIDE_TOP, top)
	self.set_limit(SIDE_RIGHT, right)
	self.set_limit(SIDE_BOTTOM, bottom)
