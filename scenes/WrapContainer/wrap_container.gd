extends Node2D

@export var enable_loop: bool = true

signal on_wrap

# Called when the node enters the scene tree for the first time.
func _ready():
	var left = get_node("LeftWrap")
	var right = get_node("RightWrap")
	var top = get_node("TopWrap")
	var bottom = get_node("BottomWrap")
	left.body_entered.connect(_on_left_wrap_body_entered)
	right.body_entered.connect(_on_right_wrap_body_entered)
	top.body_entered.connect(_on_top_wrap_body_entered)
	bottom.body_entered.connect(_on_bottom_wrap_body_entered)

func _on_left_wrap_body_entered(body):
	if body.is_in_group('Player'):
		print('left')
		on_wrap.emit("left")
		if enable_loop:
			body.position = Vector2($RightWrap.position.x - 20, body.position.y)
		else:
			body.position = Vector2($LeftWrap.position.x + 20, body.position.y)


func _on_right_wrap_body_entered(body):
	if body.is_in_group('Player'):
		print('right')
		on_wrap.emit("right")
		if enable_loop:
			body.position = Vector2($LeftWrap.position.x + 20, body.position.y)
		else:
			body.position = Vector2($RightWrap.position.x - 20, body.position.y)

func _on_top_wrap_body_entered(body):
	if body.is_in_group('Player'):
		print('top')
		on_wrap.emit("top")
		if enable_loop:
			body.position = Vector2(body.position.x, $BottomWrap.position.y - 30)
		else:
			body.position = Vector2(body.position.x, $TopWrap.position.y + 30)


func _on_bottom_wrap_body_entered(body):
	if body.is_in_group('Player'):
		print('bottom')
		on_wrap.emit("bottom")
		if enable_loop:
			body.position = Vector2(body.position.x, $TopWrap.position.y + 30)
		else:
			body.position = Vector2(body.position.x, $BottomWrap.position.y - 30)
