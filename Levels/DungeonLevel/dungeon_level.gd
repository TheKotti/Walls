extends Node2D

var player
var dungeon
var root
var subviewport

var temp_dungeon

var last_room: Area2D:
	get:
		return last_room
	set(value):
		if value != last_room:
			last_room = value
			Global.camera.move_camera_center(value)

# Called when the node enters the scene tree for the first time.
func _ready():
	player = %Player
	dungeon = %Level
	root = self
	subviewport = %SubViewport
	
	subviewport.enable_mouse_passthrough()
	
	Events.room_entered.connect(handle_room_change)
	Events.world_exited.connect(handle_world_exit)
	Events.world_entered.connect(handle_world_enter)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass

func handle_room_change(area):
	last_room = area

func handle_world_exit():
	# Move player to main node. Reparent and reposition must happen together in
	# a single deferred call so the position adjustment runs *after* the reparent
	# (in the new parent's frame), not racing the deferred reparent from the old one.
	call_deferred("move_player_out_of_bounds")

	# Create temporary duplicate dungeon and move it to main
	var oob_dungeon = dungeon.duplicate()
	oob_dungeon.global_position += (Global.magic_vector - last_room.position)
	self.call_deferred("add_child", oob_dungeon)
	temp_dungeon = oob_dungeon
	
	if !Global.show_dungeon_when_oob:
		temp_dungeon.visible = false

	# Disable mouse passthrough
	if Global.dungeon_revealed == false:
		Global.dungeon_revealed = true
		subviewport.disable_mouse_passthrough()

func handle_world_enter():
	# Delete temporary fake dungeon
	temp_dungeon.queue_free()

	# Move player back to the subviewport (see move_player_out_of_bounds for
	# why the reparent and reposition are bundled into one deferred call).
	call_deferred("move_player_in_bounds")

func move_player_out_of_bounds():
	player.reparent(self)
	player.global_position += Global.magic_vector - last_room.position

func move_player_in_bounds():
	player.reparent(subviewport)
	player.global_position -= Global.magic_vector - last_room.position
