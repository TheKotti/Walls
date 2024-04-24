extends CharacterBody2D

const BASE_SPEED = 400.0

var last_direction = Vector2.RIGHT
var animated_sprite : AnimatedSprite2D
var interaction_area : Area2D

func _ready():
	animated_sprite = $AnimatedSprite2D
	interaction_area = $InteractionArea
	add_to_group("Player")
	if self.name == 'VisiblePlayer':
		Global.visible_player = self

func _physics_process(delta):
	update_animation()
	move_and_slide()

func use_pickaxe():
	print('PICKAXING')
	var areas = interaction_area.get_overlapping_areas()
	for area in areas:
		if (area.name == 'BreakArea'):
			area.get_parent().queue_free()

#func _input(event):
	#if event.is_action_pressed('ui_select') and Global.has_pickaxe:
	#	use_pickaxe()

func update_animation():
#	if self.name == 'VisiblePlayer':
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
			interaction_area.position = Vector2(8, 0)
		elif last_direction.x < 0:
			interaction_area.position = Vector2(-8, 0)
		elif last_direction.y < 0:
			interaction_area.position = Vector2(0, -4)
		elif last_direction.y > 0:
			interaction_area.position = Vector2(0, 12)
		
		# Set animation while moving
#		if direction.x != 0:
#			animated_sprite.play("walk_right")
#		elif direction.y < 0:
#			animated_sprite.play("walk_up")
#		elif direction.y > 0:
#			animated_sprite.play("walk_down")
#	else:	
#		if last_direction.x != 0:
#			animated_sprite.play("idle_right")
#		elif last_direction.y < 0:
#			animated_sprite.play("idle_up")
#		elif last_direction.y > 0:
#			animated_sprite.play("idle_down")
			
	# Flip right facing sprite to left if needed		
	animated_sprite.flip_h = last_direction.x < 0
	

func _on_camera_mover_area_area_entered(area):
	if area.is_in_group('Room'):
		Global.last_room = area
		
		
		
	elif area.is_in_group('DungeonExit'):
		if self.name == 'VisiblePlayer':
			print('exiting')
			print(Global.last_room)
			#self.visible = !self.visible
			var asd = self.get_parent()
			print(Global.camera.position)
			self.reparent(Global.main_node)
			self.global_position += Vector2(640,300)
			
			print(asd)

		if Global.dungeon_revealed == false:
			Global.dungeon_revealed = true
			#DisplayServer.window_set_mouse_passthrough([])
			#Global.main_node.flash_darkness()

var clicked = false

func _input(event):
	if event is InputEventKey && event.keycode == KEY_H && !clicked:
			
		if self.name == 'VisiblePlayer':
			self.reparent(Global.main_node)
			var fix_vector = Vector2(640,300)
			self.position += fix_vector
			clicked = true
