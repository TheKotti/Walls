extends Node2D

var floor = 1
var viewport

# Called when the node enters the scene tree for the first time.
func _ready():
	viewport = self.get_viewport()
	$Level2/TileMap.set_layer_enabled(0, false)
	$Level3/TileMap.set_layer_enabled(0, false)
	$Level4/TileMap.set_layer_enabled(0, false)
	$Level5/TileMap.set_layer_enabled(0, false)
	$Level6/TileMap.set_layer_enabled(0, false)
	$Level1.visible = true
	$Level2.visible = true
	$Level3.visible = true
	$Level4.visible = true
	$Level5.visible = true
	$Level6.visible = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_level_1_exit_body_entered(body):
	if body.is_in_group('Player') && floor == 1:
		print('1->2')
		floor = 2
		$Level1/TileMap.set_layer_enabled(0, false)
		$Level2/TileMap.set_layer_enabled(0, true)
		var tilemap = $Level2/TileMap as TileMap
		viewport.size = Vector2(tilemap.get_used_rect().size) * 32

func _on_level_2_exit_body_entered(body):
	if body.is_in_group('Player') && floor == 2:
		print('2->3')
		floor = 3
		$Level2/TileMap.set_layer_enabled(0, false)
		$Level3/TileMap.set_layer_enabled(0, true)
		var tilemap = $Level3/TileMap as TileMap
		viewport.size = Vector2(tilemap.get_used_rect().size) * 32

func _on_level_3_exit_body_entered(body):
	if body.is_in_group('Player') && floor == 3:
		print('3->4')
		floor = 4
		$Level3/TileMap.set_layer_enabled(0, false)
		$Level4/TileMap.set_layer_enabled(0, true)
		var tilemap = $Level4/TileMap as TileMap
		viewport.size = Vector2(tilemap.get_used_rect().size) * 32

func _on_level_4_exit_body_entered(body):
	if body.is_in_group('Player') && floor == 4:
		print('4->5')
		floor = 5
		$Level4/TileMap.set_layer_enabled(0, false)
		$Level5/TileMap.set_layer_enabled(0, true)
		var tilemap = $Level5/TileMap as TileMap
		viewport.size = Vector2(tilemap.get_used_rect().size) * 32

func _on_level_5_exit_body_entered(body):
	if body.is_in_group('Player') && floor == 5:
		print('5->6')
		floor = 6
		$Level5/TileMap.set_layer_enabled(0, false)
		$Level6/TileMap.set_layer_enabled(0, true)
		var tilemap = $Level6/TileMap as TileMap
		viewport.size = Vector2(tilemap.get_used_rect().size) * 32


func _on_level_6_exit_body_entered(body):
	if body.is_in_group('Player') && floor == 6:
		print('6->7')
		floor = 7
		$Level6/TileMap.set_layer_enabled(0, false)


func _on_left_wrap_body_entered(body):
	if body.is_in_group('Player'):
		body.position = Vector2($RightWrap.position.x - 20, body.position.y)


func _on_right_wrap_body_entered(body):
	if body.is_in_group('Player'):
		body.position = Vector2($LeftWrap.position.x + 20, body.position.y)


func _on_top_wrap_body_entered(body):
	if body.is_in_group('Player'):
		body.position = Vector2(body.position.x, $BottomWrap.position.y - 20)


func _on_bottom_wrap_body_entered(body):
	if body.is_in_group('Player'):
		body.position = Vector2(body.position.x, $TopWrap.position.y + 20)
