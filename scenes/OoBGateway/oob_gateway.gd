extends Node2D

signal world_exited
signal world_entered

# Called when the node enters the scene tree for the first time.
func _ready():
	add_to_group('DungeonGateway')
	$Entrance.add_to_group('DungeonEntrance')
	$Exit.add_to_group('DungeonExit')
	$Entrance.area_entered.connect(on_world_entered)
	$Exit.area_entered.connect(on_world_exited)

func on_world_exited(area):
	if area.name == 'CameraMoverArea' && Global.is_inbounds:
		print('going out')
		Global.is_inbounds = false
		AudioServer.set_bus_mute(AudioServer.get_bus_index("Master"), true)
		Events.world_exited.emit()

func on_world_entered(area):
	if area.name == 'CameraMoverArea' && !Global.is_inbounds:
		print('coming in')
		AudioServer.set_bus_mute(AudioServer.get_bus_index("Master"), false)
		Global.is_inbounds = true
		Events.world_entered.emit()
