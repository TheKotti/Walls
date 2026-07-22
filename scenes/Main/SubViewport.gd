extends SubViewport

# Called when the node enters the scene tree for the first time.
func _ready():
	get_viewport().transparent_bg = true
	
func enable_mouse_passthrough():
	# Make the area surrounding the playable area transparent and allow mouse passthrough
	var _viewport_corners = get_viewport_corners()
	DisplayServer.window_set_mouse_passthrough(_viewport_corners)
	
func disable_mouse_passthrough():
	DisplayServer.window_set_mouse_passthrough([])

func get_viewport_corners():
	var rect = self.get_visible_rect()

	# Derive the frame's on-screen top-left from the SubViewportContainer's
	# actual position instead of a fixed constant, so the passthrough region
	# follows the window when move_camera_window tweens/resizes it.
	var container = get_parent()
	var origin = container.global_position if container is Control else Vector2(640, 300)
	var xpos = origin.x # Top-left X position of the frame
	var ypos = origin.y # Top-left Y position of the frame
	var width = rect.size.x
	var height = rect.size.y
	var viewport_size_multiplier = self.get_screen_transform().get_scale()

	var viewport_corners: PackedVector2Array = [
		Vector2(xpos, ypos) * viewport_size_multiplier, # Top left corner
		Vector2(xpos + width, ypos) * viewport_size_multiplier, # Top right corner
		Vector2(xpos + width, ypos + height) * viewport_size_multiplier, # Bottom Right corner
		Vector2(xpos, ypos + height) * viewport_size_multiplier, # Bottom left corner
	  ]
	
	return viewport_corners
