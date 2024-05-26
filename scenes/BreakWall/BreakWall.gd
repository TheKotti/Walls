extends Area2D

@export var wall_type: Global.BREAKWALL_TYPE

# Called when the node enters the scene tree for the first time.
func _ready():
	self.add_to_group("BreakArea")
	
	if Global.deleted_things.has(self.name):
		self.queue_free()
	
	for wall in $Walls.get_children():
		if wall.get_meta('wall_type_enum') != wall_type:
			wall.set_layer_enabled(0, false)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass

func destroy():
	Global.deleted_things.append(self.name)
	self.queue_free()
