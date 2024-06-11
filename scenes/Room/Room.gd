extends Area2D

signal room_entered(new_area)

# Called when the node enters the scene tree for the first time.
func _ready():
	self.add_to_group('Room')
	
	self.area_entered.connect(on_player_entered)


func on_player_entered(area):
	if area.name == 'CameraMoverArea' && Global.is_inbounds:
		Events.room_entered.emit(self)
