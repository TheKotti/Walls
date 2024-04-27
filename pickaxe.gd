extends Area2D

# Called when the node enters the scene tree for the first time.
func _ready():
	if Global.has_pickaxe:
		self.queue_free()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func _on_body_entered(body):
	if body.is_in_group('Player'):
		Global.has_pickaxe = true
		self.queue_free()
