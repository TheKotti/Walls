extends Area2D

@export var wall: bool
@export var rubble: bool

# Called when the node enters the scene tree for the first time.
func _ready():
	if Global.deleted_things.has(self.name):
		self.queue_free()
		
	self.add_to_group("BreakArea")
	
	$CollisionShape2D/Placeholder.visible = false
	if wall:
		$CollisionShape2D/Wall.visible = true
	elif rubble:
		$CollisionShape2D/Rubble.visible = true
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func destroy():
	Global.deleted_things.append(self.name)
	self.queue_free()
