extends Node2D

@export var is_lit = false

signal fire_lit
signal fire_unlit

var fire
var flicker_tween

# Called when the node enters the scene tree for the first time.
func _ready():
	self.add_to_group("Fireplace")
	
	fire = $Tilemaps/Fire
	if is_lit:
		fire.get_child(0).set_layer_enabled(0, true)
		fire.visible = true
		flicker()
	else:
		fire.get_child(0).set_layer_enabled(0, false)
		fire.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass
	
func flicker():
	if is_lit:
		flicker_tween = create_tween().set_loops()
		flicker_tween.tween_property(fire, 'scale', Vector2(0.8, 0.8), 0.2)
		flicker_tween.chain().tween_property(fire, 'scale', Vector2(1, 1), 0.2)

func light():
	is_lit = true
	fire.get_child(0).set_layer_enabled(0, true)
	fire.visible = true
	flicker()
	fire_lit.emit()
	
	
func unlight():
	is_lit = false
	fire.get_child(0).set_layer_enabled(0, false)
	fire.visible = false
	flicker_tween.kill()
	fire_unlit.emit()

func toggle():
	if (is_lit):
		unlight()
	else:
		light()
