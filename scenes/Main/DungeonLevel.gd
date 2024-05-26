extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
	Global.main_node = self


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass

func darken_screen():
	$FullScreen.visible = true
	self.set_modulate(Color(0,0,0,1))

func lighten_screen():
	$FullScreen.visible = false
	self.set_modulate(Color(1,1,1,1))
	
func flash_darkness():
	darken_screen()
	await get_tree().create_timer(2.0).timeout
	lighten_screen()
