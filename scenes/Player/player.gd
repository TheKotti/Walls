extends CharacterBody2D

const BASE_SPEED = 400.0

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
