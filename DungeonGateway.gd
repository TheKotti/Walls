extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
	add_to_group('DungeonGateway')
	$Entrance.add_to_group('DungeonEntrance')
	$Exit.add_to_group('DungeonExit')


