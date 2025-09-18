extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready():
	await get_tree().create_timer(0.2).timeout
	Global.camera.position_smoothing_speed = 40
	
	var subviewport = %SubViewport
	subviewport.disable_mouse_passthrough()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass
