extends Node2D

var area = 1

# Called when the node enters the scene tree for the first time.
func _ready():
	var to_bottom = get_node("BottomTrigger")
	var to_top = get_node("TopTrigger")
	to_bottom.body_entered.connect(_on_bottom_half_body_entered)
	to_top.body_entered.connect(_on_top_half_body_entered)
	$TileMap2.set_layer_enabled(0, false)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass

func _on_bottom_half_body_entered(body):
	if body.is_in_group('Player') && area == 1:
		print('top->bottom')
		area = 2
		$TileMap.set_layer_enabled(0, false)
		$TileMap2.set_layer_enabled(0, true)
		
func _on_top_half_body_entered(body):
	if body.is_in_group('Player') && area == 2:
		print('bottom->top')
		area = 1
		$TileMap.set_layer_enabled(0, true)
		$TileMap2.set_layer_enabled(0, false)
		

func _on_ladder_down_body_entered(body):
	if body.is_in_group('Player'):
		get_tree().change_scene_to_file("res://Levels/StaircaseLevel/staircase_level.tscn")
