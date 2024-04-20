extends CharacterBody2D

const BASE_SPEED = 400.0

var last_direction = Vector2.RIGHT
var animated_sprite : AnimatedSprite2D
var interaction_area : Area2D

var camera2D : Camera2D
var camera_speed = 100
var camera_current
var camera_target

func _ready():
	animated_sprite = $AnimatedSprite2D
	interaction_area = $InteractionArea
	camera2D = $Camera2D
	add_to_group("Player")

func _physics_process(delta):
	update_animation()
	update_camera(delta)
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
	
func update_camera(delta):
	#print(camera_target)
	if camera_target:
		camera2D.limit_top = camera_target.top
		camera2D.limit_right = camera_target.right
		camera2D.limit_bottom = camera_target.bottom
		camera2D.limit_left = camera_target.left
		camera_target = null

func _on_camera_mover_area_area_entered(area):
	print('areaaa')
	if area.is_in_group('Room'):
		print('isroom')
		var rect_size = area.get_node('CollisionShape2D').get_shape().get_size()
		
		camera_target = {
			'top': area.global_position.y,
			'right': area.global_position.x + rect_size.x,
			'bottom': area.global_position.y + rect_size.y,
			'left': area.global_position.x
		}
		print(camera_target)
		
		if (camera_current == null):
			camera_current = camera_target
