extends CharacterBody2D

const BASE_SPEED = 400.0

var is_inbounds = true

var last_direction = Vector2.RIGHT
var animated_sprite: AnimatedSprite2D
var interaction_area: Area2D

func _ready():
	animated_sprite = $AnimatedSprite2D
	interaction_area = $InteractionArea
	add_to_group("Player")

func _physics_process(_delta):
	update_animation()
	move_and_slide()

func use_item():
	if Global.items_received.has(Global.ITEM_TYPE.PICKAXE):
		print('PICKAXING')
		var areas = interaction_area.get_overlapping_areas()
		for area in areas:
			if (area.is_in_group('BreakArea')):
				area.destroy()
				
	if Global.items_received.has(Global.ITEM_TYPE.TORCH):
		print('TORCHING')
		var areas = interaction_area.get_overlapping_areas()
		for area in areas:
			if (area.is_in_group('Fireplace')):
				area.toggle()

func _input(event):
	if event.is_action_pressed('ui_select'):
		use_item()

func update_animation():
	#print(self.name + ' ' + JSON.stringify(self.position))
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down").normalized()

	# Set character speed
	velocity = direction * BASE_SPEED
	
	if direction != Vector2.ZERO:
		# Keep track of last direction
		last_direction = direction
		
		# Move interaction area to be in front of the character
		if last_direction.x > 0:
			interaction_area.position = Vector2(11, 0)
		elif last_direction.x < 0:
			interaction_area.position = Vector2( - 11, 0)
		elif last_direction.y < 0:
			interaction_area.position = Vector2(0, -11)
		elif last_direction.y > 0:
			interaction_area.position = Vector2(0, 11)
		
		# Set animation while moving
		if direction.x != 0:
			animated_sprite.play("walk_right")
		elif direction.y < 0:
			animated_sprite.play("walk_up")
		elif direction.y > 0:
			animated_sprite.play("walk_down")
	else:
		if last_direction.x != 0:
			animated_sprite.play("idle_right")
		elif last_direction.y < 0:
			animated_sprite.play("idle_up")
		elif last_direction.y > 0:
			animated_sprite.play("idle_down")
			
	# Flip right facing sprite to left if needed		
	animated_sprite.flip_h = last_direction.x < 0

func _on_camera_mover_area_area_entered(area):
	if Global.main_node.name == 'DesertLevel':
		handle_camera_dungeon(area)
		
	elif Global.main_node.name == 'DungeonLevel':
		handle_camera_dungeon(area)
		
	elif  Global.main_node.name == 'MovingDungeonLevel':
		handle_camera_moving_dungeon(area)


#############  CAMERA HANDLING  ################
func handle_camera_moving_dungeon(area):
		if area.is_in_group('Room') && is_inbounds:
			Global.last_room = area
			
		elif area.is_in_group('DungeonExit') && is_inbounds:
			print("going out")
			is_inbounds = false
			
			# Move self to main node
			#self.reparent(Global.main_node)
			self.call_deferred("reparent", Global.main_node)
			self.global_position += Global.magic_vector
			
			# Create temporary duplicate dungeon and move it to main
			var dungeon = Global.main_node.get_node('%VisibleDungeon')
			var temp_dungeon = dungeon.duplicate()
			
			temp_dungeon.global_position += Global.magic_vector
			if !Global.show_dungeon_when_oob:
				temp_dungeon.visible = false
			#Global.main_node.add_child(temp_dungeon)
			Global.main_node.call_deferred("add_child", temp_dungeon)
			Global.temp_dungeon = temp_dungeon
			
		elif area.is_in_group('DungeonEntrance') && !is_inbounds:
			print("coming in")
			is_inbounds = true
			
			# Delete temporary fake dungeon
			Global.temp_dungeon.queue_free()
			
			# Move self to subviewport
			#self.reparent(Global.subviewport)
			self.call_deferred("reparent", Global.subviewport)
			self.global_position -= Global.magic_vector

func handle_camera_dungeon(area):	
	if area.is_in_group('Room') && is_inbounds:
		Global.last_room = area
				
	elif area.is_in_group('DungeonExit') && is_inbounds:
		print("going out")
		is_inbounds = false
		
		# Move self to main node
		#self.reparent(Global.main_node)
		self.call_deferred("reparent", Global.main_node)
		self.global_position += Global.magic_vector - Global.last_room.position
		
		# Create temporary duplicate dungeon and move it to main
		var dungeon = Global.main_node.get_node('%VisibleDungeon')
		var temp_dungeon = dungeon.duplicate()
		
		temp_dungeon.global_position += (Global.magic_vector - Global.last_room.position)
		if !Global.show_dungeon_when_oob:
			temp_dungeon.visible = false
		#Global.main_node.add_child(temp_dungeon)
		Global.main_node.call_deferred("add_child", temp_dungeon)
		Global.temp_dungeon = temp_dungeon
		
		# Disable mouse passthrough
		if Global.dungeon_revealed == false:
			Global.dungeon_revealed = true
			#DisplayServer.window_set_mouse_passthrough([])
			#Global.main_node.flash_darkness()
			
	elif area.is_in_group('DungeonEntrance') && !is_inbounds:
		print("coming in")
		is_inbounds = true
		
		# Delete temporary fake dungeon
		Global.temp_dungeon.queue_free()
		
		# Move self to subviewport
		#self.reparent(Global.subviewport)
		self.call_deferred("reparent", Global.subviewport)
		self.global_position -= Global.magic_vector - Global.last_room.position
