extends CharacterBody2D

const BASE_SPEED = 350.0

var last_direction = Vector2.RIGHT
var animated_sprite: AnimatedSprite2D
var audio_player: AudioStreamPlayer
var interaction_area: Area2D

var pickaxe_sound = preload("res://assets/sfx/pickaxe.wav")
var breakwall_sound = preload("res://assets/sfx/breakwall.wav")

func _ready():
	animated_sprite = $AnimatedSprite2D
	audio_player = $AudioStreamPlayer
	interaction_area = $InteractionArea
	add_to_group("Player")

func _physics_process(_delta):
	update_animation()
	move_and_slide()

func use_pickaxe():	
	if Global.items_received.has(Enums.ITEM_TYPE.PICKAXE):
		print('PICKAXING')
		play_sound(pickaxe_sound)
		var areas = interaction_area.get_overlapping_areas()
		for area in areas:
			if (area.is_in_group('BreakArea')):
				area.destroy()
				play_sound(breakwall_sound)

func use_torch():
	if Global.items_received.has(Enums.ITEM_TYPE.TORCH):
		print('TORCHING')
		var areas = interaction_area.get_overlapping_areas()
		for area in areas:
			if (area.is_in_group('Fireplace')):
				area.toggle()
				
func use_flute():
	if Global.items_received.has(Enums.ITEM_TYPE.FLUTE):
		print('FLUTING')
		Global.camera_state = (Global.camera_state + 1) as Enums.CAMERA_STATE
		if Global.camera_state == Enums.CAMERA_STATE.size():
			Global.camera_state = 0 as Enums.CAMERA_STATE
		print(Global.camera_state)
		
		if Global.camera_state == Enums.CAMERA_STATE.CENTER:
			Global.camera.position_smoothing_enabled = true
			Global.current_room_position = Vector2(Global.camera.limit_left, Global.camera.limit_top)
		elif Global.camera_state == Enums.CAMERA_STATE.MOVING:
			Global.camera.position_smoothing_enabled = false
			
func _input(event):
	if event.is_action_pressed('ui_select'):
		use_pickaxe()
		use_torch()
		use_flute()
		
	if event is InputEventKey and event.is_pressed() and not event.is_echo():
		if event.keycode == KEY_Z:
			use_pickaxe()
		elif event.keycode == KEY_X:
			use_torch()
		elif event.keycode == KEY_C:
			use_flute()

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
