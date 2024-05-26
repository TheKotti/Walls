extends Node2D

@export var is_lit = false

var fire

# Called when the node enters the scene tree for the first time.
func _ready():
	self.add_to_group("Fireplace")
	
	fire = $Tilemaps/Fire
	if is_lit:
		fire.set_layer_enabled(0, true)
	else:
		fire.set_layer_enabled(0, false)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func light():
	is_lit = true
	fire.set_layer_enabled(0, true)
	
func unlight():
	is_lit = false
	fire.set_layer_enabled(0, false)

func toggle():
	if (is_lit):
		unlight()
	else:
		light()
