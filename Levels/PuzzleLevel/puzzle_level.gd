extends Node2D

var player
var dungeon
var reverse_dungeon
var root
var subviewport

# All this temp dungeon shit is probably unnecessary and prone to bugs, but it shall stay as long as it works
var temp_dungeon
var temp_reverse_dungeon
var correct_counter: int = 0
var wrap_counter: int = 0
var correct_sequence = ["top", "left", "right", "top"]

var last_room: Area2D:
	get:
		return last_room
	set(value):
		last_room = value
		Global.camera.move_camera_center(value)

# Called when the node enters the scene tree for the first time.
func _ready():
	player = %Player
	dungeon = %World
	reverse_dungeon = %ReverseWorld
	root = self
	subviewport = %SubViewport
	

	subviewport.disable_mouse_passthrough()
	
	$WrapContainer.on_wrap.connect(handle_wrap)
	Events.room_entered.connect(handle_room_change)
	Events.world_exited.connect(handle_world_exit)
	Events.world_entered.connect(handle_world_enter)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass

func handle_room_change(area):
	last_room = area
	
func handle_wrap(direction):
	# First wrap
	if wrap_counter == 0:
		temp_dungeon.scale = Vector2(0,0)
		%World.scale = Vector2(0,0)
		temp_reverse_dungeon.scale = Vector2(0,0)
		%ReverseWorld.scale = Vector2(0,0)
	
	# Secuence failed
	if direction != correct_sequence[correct_counter]:
		correct_counter = 0
		wrap_counter = wrap_counter + 1
		if wrap_counter >= 3:
			wrap_counter = 0
			temp_dungeon.scale = Vector2(1,1)
			%World.scale = Vector2(1,1)
	
	# Sequence successful
	if direction == correct_sequence[correct_counter]:
		correct_counter = correct_counter + 1
		wrap_counter = wrap_counter + 1
		if correct_counter == correct_sequence.size():
			correct_counter = 0
			temp_reverse_dungeon.scale = Vector2(1,1)
			%ReverseWorld.scale = Vector2(1,1)

func handle_world_exit():
	# Move player to main node. Reparent and reposition must happen together in
	# a single deferred call so the position adjustment runs *after* the reparent
	# (in the new parent's frame), not racing the deferred reparent from the old one.
	call_deferred("move_player_out_of_bounds")

	# Create temporary duplicate dungeon and move it to main
	var oob_dungeon = dungeon.duplicate()
	var oob_reverse_dungeon = reverse_dungeon.duplicate()
	oob_dungeon.global_position += (Global.magic_vector - last_room.position)
	oob_reverse_dungeon.global_position += (Global.magic_vector - last_room.position)
	self.call_deferred("add_child", oob_dungeon)
	self.call_deferred("add_child", oob_reverse_dungeon)
	temp_dungeon = oob_dungeon
	temp_reverse_dungeon = oob_reverse_dungeon
	
	if !Global.show_dungeon_when_oob:
		temp_dungeon.visible = false
		temp_reverse_dungeon.visible = false

	# Disable mouse passthrough
	if Global.dungeon_revealed == false:
		Global.dungeon_revealed = true

func handle_world_enter():
	# Delete temporary fake dungeon
	temp_dungeon.queue_free()
	temp_reverse_dungeon.queue_free()

	# Move player back to the subviewport (see move_player_out_of_bounds for
	# why the reparent and reposition are bundled into one deferred call).
	call_deferred("move_player_in_bounds")

func move_player_out_of_bounds():
	player.reparent(self)
	player.global_position += Global.magic_vector - last_room.position

func move_player_in_bounds():
	player.reparent(subviewport)
	player.global_position -= Global.magic_vector - last_room.position
