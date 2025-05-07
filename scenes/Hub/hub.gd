extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass

func _on_to_desert_body_entered(body):
	if body.is_in_group('Player'):
		get_tree().change_scene_to_file("res://Levels/DesertLevel/desert_level.tscn")

func _on_to_dungeon_body_entered(body):
	if body.is_in_group('Player'):
		get_tree().change_scene_to_file("res://Levels/DungeonLevel/dungeon_level.tscn")

func _on_to_moving_dungeon_body_entered(body):
	if body.is_in_group('Player'):
		get_tree().change_scene_to_file("res://Levels/MovingDungeonLevel/moving_dungeon_level.tscn")

func _on_to_staircase_body_entered(body):
	if body.is_in_group('Player'):
		get_tree().change_scene_to_file("res://Levels/StaircaseLevel/staircase_level.tscn")

func _on_to_mixed_dungeon_body_entered(body):
	if body.is_in_group('Player'):
		get_tree().change_scene_to_file("res://Levels/MixedDungeonLevel/mixed_dungeon_level.tscn")

func _on_to_puzzle_body_entered(body):
	if body.is_in_group('Player'):
		get_tree().change_scene_to_file("res://Levels/PuzzleLevel/puzzle_level.tscn")
