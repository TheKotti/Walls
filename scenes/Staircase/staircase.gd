extends Node2D

var floor_number = 1
var viewport
var wrap_count = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	viewport = self.get_viewport()
	$WrapContainer.on_wrap.connect(handle_wrap)
	$Level2/TileMap.set_layer_enabled(0, false)
	$Level3/TileMap.set_layer_enabled(0, false)
	$Level4/TileMap.set_layer_enabled(0, false)
	$Level5/TileMap.set_layer_enabled(0, false)
	$Level6/TileMap.set_layer_enabled(0, false)
	$Level7/TileMap.set_layer_enabled(0, false)
	$Level1.visible = true
	$Level2.visible = true
	$Level3.visible = true
	$Level4.visible = true
	$Level5.visible = true
	$Level6.visible = true
	$Level7.visible = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass


func handle_wrap(_direction):
	print(wrap_count)
	if floor_number == 7:
		wrap_count = wrap_count + 1
		if (wrap_count == 2):
			floor_number = 8
			$Level7/TileMap.set_layer_enabled(0, true)

func _on_level_1_exit_body_entered(body):
	if body.is_in_group('Player') && floor_number == 1:
		print('1->2')
		floor_number = 2
		$Level1/TileMap.set_layer_enabled(0, false)
		$Level2/TileMap.set_layer_enabled(0, true)
		var tilemap = $Level2/TileMap as TileMap
		viewport.size = Vector2(tilemap.get_used_rect().size) * 32

func _on_level_2_exit_body_entered(body):
	if body.is_in_group('Player') && floor_number == 2:
		print('2->3')
		floor_number = 3
		$Level2/TileMap.set_layer_enabled(0, false)
		$Level3/TileMap.set_layer_enabled(0, true)
		var tilemap = $Level3/TileMap as TileMap
		viewport.size = Vector2(tilemap.get_used_rect().size) * 32

func _on_level_3_exit_body_entered(body):
	if body.is_in_group('Player') && floor_number == 3:
		print('3->4')
		floor_number = 4
		$Level3/TileMap.set_layer_enabled(0, false)
		$Level4/TileMap.set_layer_enabled(0, true)
		var tilemap = $Level4/TileMap as TileMap
		viewport.size = Vector2(tilemap.get_used_rect().size) * 32

func _on_level_4_exit_body_entered(body):
	if body.is_in_group('Player') && floor_number == 4:
		print('4->5')
		floor_number = 5
		$Level4/TileMap.set_layer_enabled(0, false)
		$Level5/TileMap.set_layer_enabled(0, true)
		var tilemap = $Level5/TileMap as TileMap
		viewport.size = Vector2(tilemap.get_used_rect().size) * 32

func _on_level_5_exit_body_entered(body):
	if body.is_in_group('Player') && floor_number == 5:
		print('5->6')
		floor_number = 6
		$Level5/TileMap.set_layer_enabled(0, false)
		$Level6/TileMap.set_layer_enabled(0, true)
		var tilemap = $Level6/TileMap as TileMap
		viewport.size = Vector2(tilemap.get_used_rect().size) * 32


func _on_level_6_exit_body_entered(body):
	if body.is_in_group('Player') && floor_number == 6:
		print('6->7')
		floor_number = 7
		AudioServer.set_bus_mute(AudioServer.get_bus_index("Master"), true)
		$Level6/TileMap.set_layer_enabled(0, false)
		


func _on_level_7_exit_body_entered(body):
	if body.is_in_group('Player') && floor_number == 8:
		AudioServer.set_bus_mute(AudioServer.get_bus_index("Master"), false)
		get_tree().change_scene_to_file("res://Levels/DesertLevel/desert_level.tscn")
