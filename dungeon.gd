extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
	for child in $Rooms.get_children():
		child.add_to_group('Room')

