extends Node2D

var floor = 1
var viewport

# Called when the node enters the scene tree for the first time.
func _ready():
	viewport = self.get_viewport()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_level_1_exit_body_entered(body):
	if body.is_in_group('Player'):
		floor = 2
		$Level1.free()
		$Level2.visible = true
		var tilemap = $Level2/TileMap as TileMap
		viewport.size = Vector2(tilemap.get_used_rect().size) * 32


func _on_level_2_exit_body_entered(body):
	if body.is_in_group('Player'):
		floor = 2
		$Level2.free()
		$Level3.visible = true
		var tilemap = $Level3/TileMap as TileMap
		viewport.size = Vector2(tilemap.get_used_rect().size) * 32
