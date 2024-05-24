extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_ladder_down_body_entered(body):
	if Global.main_node.name == 'DungeonLevel':
		if body.is_in_group('Player'):
			get_tree().change_scene_to_file("res://Levels/MovingDungeonLevel/moving_dungeon_level.tscn")

	elif Global.main_node.name == 'MovingDungeonLevel':
		if body.is_in_group('Player'):
			get_tree().change_scene_to_file("res://Levels/StaircaseLevel/staircase_level.tscn")
