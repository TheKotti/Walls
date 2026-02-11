extends CharacterBody2D

const BASE_SPEED = 350.0

var last_direction = Vector2.RIGHT
var animated_sprite: AnimatedSprite2D
var audio_player: AudioStreamPlayer
var interaction_area: Area2D
var inventory_visible = false
var is_attacking = false

var pickaxe_sound = preload("res://assets/sfx/pickaxe.wav")
var breakwall_sound = preload("res://assets/sfx/breakwall.wav")

func _ready():
	animated_sprite = $AnimatedSprite2D
	audio_player = $AudioStreamPlayer
	interaction_area = $InteractionArea
	
	$InventoryDisplay/Timer.timeout.connect(hide_inventory)
	$AnimatedSprite2D.animation_finished.connect(on_attack_animation_end)
	add_to_group("Player")

func _physics_process(_delta):
	if is_attacking == false:
		update_animation()
		move_and_slide()

func use_pickaxe():	
	if Global.items_received.has(Enums.ITEM_TYPE.PICKAXE) or true:
		play_attack_animation()
		var tween = get_tree().create_tween()
		tween.set_ease(Tween.EASE_OUT)
		tween.set_trans(Tween.TRANS_EXPO)
			
		if last_direction.x != 0:
			if last_direction.x < 0:
				$InteractionArea/UsedItems/Pickaxe.scale.x = -1
				$InteractionArea/UsedItems/Pickaxe.rotation_degrees = 25
				$InteractionArea/UsedItems/Pickaxe.position.y = 8
				tween.tween_property($InteractionArea/UsedItems/Pickaxe, "rotation_degrees", -45, 0.2)
			else:
				$InteractionArea/UsedItems/Pickaxe.scale.x = 1
				$InteractionArea/UsedItems/Pickaxe.rotation_degrees = -25
				$InteractionArea/UsedItems/Pickaxe.position.y = 8
				tween.tween_property($InteractionArea/UsedItems/Pickaxe, "rotation_degrees", 45, 0.2)
		elif last_direction.y < 0:
			$InteractionArea/UsedItems/Pickaxe.scale.x = -1
			$InteractionArea/UsedItems/Pickaxe.rotation_degrees = 100
			$InteractionArea/UsedItems/Pickaxe.position.y = 0
			tween.tween_property($InteractionArea/UsedItems/Pickaxe, "rotation_degrees", 0, 0.2)
		elif last_direction.y > 0:
			$InteractionArea/UsedItems/Pickaxe.scale.x = 1
			$InteractionArea/UsedItems/Pickaxe.rotation_degrees = 115
			$InteractionArea/UsedItems/Pickaxe.position.y = 0
			tween.tween_property($InteractionArea/UsedItems/Pickaxe, "rotation_degrees", 180, 0.2)
		
		$InteractionArea/UsedItems/Pickaxe.visible = true
		play_sound(pickaxe_sound)
		
		var areas = interaction_area.get_overlapping_areas()
		for area in areas:
			if (area.is_in_group('BreakArea')):
				area.destroy()
				play_sound(breakwall_sound)

func use_torch():
	if Global.items_received.has(Enums.ITEM_TYPE.TORCH) or true:
		play_attack_animation()
		var tween = get_tree().create_tween()
		tween.set_ease(Tween.EASE_OUT)
		tween.set_trans(Tween.TRANS_EXPO)
			
		if last_direction.x != 0:
			if last_direction.x < 0:
				$InteractionArea/UsedItems/Torch.scale.x = -1
				$InteractionArea/UsedItems/Torch.rotation_degrees = 25
				$InteractionArea/UsedItems/Torch.position.y = 8
				tween.tween_property($InteractionArea/UsedItems/Torch, "rotation_degrees", -45, 0.2)
			else:
				$InteractionArea/UsedItems/Torch.scale.x = 1
				$InteractionArea/UsedItems/Torch.rotation_degrees = -25
				$InteractionArea/UsedItems/Torch.position.y = 8
				tween.tween_property($InteractionArea/UsedItems/Torch, "rotation_degrees", 45, 0.2)
		elif last_direction.y < 0:
			$InteractionArea/UsedItems/Torch.scale.x = -1
			$InteractionArea/UsedItems/Torch.rotation_degrees = 100
			$InteractionArea/UsedItems/Torch.position.y = 0
			tween.tween_property($InteractionArea/UsedItems/Torch, "rotation_degrees", 0, 0.2)
		elif last_direction.y > 0:
			$InteractionArea/UsedItems/Torch.scale.x = 1
			$InteractionArea/UsedItems/Torch.rotation_degrees = 115
			$InteractionArea/UsedItems/Torch.position.y = 0
			tween.tween_property($InteractionArea/UsedItems/Torch, "rotation_degrees", 180, 0.2)
		
		play_sound(pickaxe_sound)
		$InteractionArea/UsedItems/Torch.visible = true
		var areas = interaction_area.get_overlapping_areas()
		for area in areas:
			if (area.is_in_group('Fireplace')):
				area.toggle()
				
func use_flute():
	if Global.items_received.has(Enums.ITEM_TYPE.FLUTE):
		Global.camera_state = (Global.camera_state + 1) as Enums.CAMERA_STATE
		if Global.camera_state == Enums.CAMERA_STATE.size():
			Global.camera_state = 0 as Enums.CAMERA_STATE

		
		if Global.camera_state == Enums.CAMERA_STATE.CENTER:
			Global.camera.position_smoothing_enabled = true
			Global.current_room_position = Vector2(Global.camera.limit_left, Global.camera.limit_top)
		elif Global.camera_state == Enums.CAMERA_STATE.MOVING:
			Global.camera.position_smoothing_enabled = false		
			
func show_inventory():
	if Global.selected_item != Enums.ITEM_TYPE.NOTHING:	
		if inventory_visible == false:
			inventory_visible = true
			$InventoryDisplay/Base.modulate = Color(1,1,1,1)
			for child in $InventoryDisplay.get_children().filter(func(node): return node.has_meta("item_type_enum")):
				if child.get_meta('item_type_enum') == Global.selected_item:
					child.modulate = Color(1,1,1,1)		
		else:
			for child in $InventoryDisplay.get_children().filter(func(node): return node.has_meta("item_type_enum")):
				if child.get_meta('item_type_enum') == Global.selected_item:
					child.modulate = Color(1,1,1,0)
				
			var current_item_index = Global.items_received.find(Global.selected_item)
			var is_last_item = Global.items_received.size() == current_item_index + 1
			if is_last_item:
				Global.selected_item = Global.items_received[0]
			else:
				Global.selected_item = Global.items_received[current_item_index + 1]
				
			for child in $InventoryDisplay.get_children().filter(func(node): return node.has_meta("item_type_enum")):
				if child.get_meta('item_type_enum') == Global.selected_item:
					child.modulate = Color(1,1,1,1)		
		
		$InventoryDisplay/Timer.start(2)
		
func hide_inventory():
	$InventoryDisplay/Timer.stop()
	for child in $InventoryDisplay.get_children():
		if child is TileMap:
			child.modulate = Color(1,1,1,0)	
	inventory_visible = false
	
func _input(event):
	# Space to use selected item
	if event.is_action_pressed('ui_select'):
		if Global.selected_item == Enums.ITEM_TYPE.PICKAXE:
			use_pickaxe()
		if Global.selected_item == Enums.ITEM_TYPE.TORCH:
			use_torch()
		if Global.selected_item == Enums.ITEM_TYPE.FLUTE:
			use_flute()
		
	# Tab to show and toggle items
	if event.is_action_pressed('ui_focus_next'):
		show_inventory()
	
	# For debugging
	if event is InputEventKey and event.is_pressed() and not event.is_echo():
		if event.keycode == KEY_Z:
			use_pickaxe()
		elif event.keycode == KEY_X:
			use_torch()
		elif event.keycode == KEY_C:
			use_flute()
		
func play_attack_animation():
	is_attacking = true
	
	if last_direction.x != 0:
		animated_sprite.play("attack_right")
	elif last_direction.y < 0:
		animated_sprite.play("attack_up")
	elif last_direction.y > 0:
		animated_sprite.play("attack_down")
	
	# Flip right facing sprite to left if needed		
	animated_sprite.flip_h = last_direction.x < 0
	
func on_attack_animation_end():
	if is_attacking:
		for child in $InteractionArea/UsedItems.get_children():
			if child is TileMap:

				child.visible = false
		is_attacking = false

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
		update_interaction_area()
		
		# Set animation while moving
		# abs checks because for some reason the vector decided to be 0.99 instead of 1
		if direction.x != 0 && abs(direction.x) > abs(direction.y):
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

func update_interaction_area():
	if last_direction.x > 0:
		interaction_area.position = Vector2(11, 0)
	elif last_direction.x < 0:
		interaction_area.position = Vector2(-11, 0)
	elif last_direction.y < 0:
		interaction_area.position = Vector2(0, -11)
	elif last_direction.y > 0:
		interaction_area.position = Vector2(0, 11)

func play_sound(sound):
	audio_player.stream = sound
	audio_player.play()
