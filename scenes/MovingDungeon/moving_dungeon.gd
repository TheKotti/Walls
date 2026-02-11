extends Node2D

var audio_player: AudioStreamPlayer = AudioStreamPlayer.new()
var breakwall_sound = preload("res://assets/sfx/breakwall.wav")

var area = 1

var fireplace1
var fireplace2

# Called when the node enters the scene tree for the first time.
func _ready():
	add_child(audio_player)
	
	fireplace1 = $Half2/Fireplace
	fireplace2 = $Half2/Fireplace2
	
	fireplace1.fire_lit.connect(check_fires)
	fireplace2.fire_lit.connect(check_fires)

	var to_bottom = get_node("BottomTrigger")
	var to_top = get_node("TopTrigger")
	to_bottom.body_entered.connect(_on_bottom_half_body_entered)
	to_top.body_entered.connect(_on_top_half_body_entered)
	$Half2.scale = Vector2(0,0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass
	
func check_fires():
	print('fire?')
	var wall = $Half2/HiddenWall
	if wall != null && fireplace1.is_lit && fireplace2.is_lit:
		print('FIRE!')
		play_sound(breakwall_sound)
		wall.queue_free()
		
func play_sound(sound):
	audio_player.stream = sound
	audio_player.play()

func _on_bottom_half_body_entered(body):
	if body.is_in_group('Player') && area == 1:
		print('top->bottom')
		area = 2
		$Half1.scale = Vector2(0,0)
		$Half2.scale = Vector2(1,1)
		
func _on_top_half_body_entered(body):
	if body.is_in_group('Player') && area == 2:
		print('bottom->top')
		area = 1
		$Half2.scale = Vector2(0,0)
		$Half1.scale = Vector2(1,1)

func _on_ladder_down_body_entered(body):
	if body.is_in_group('Player') && area == 2:
		get_tree().change_scene_to_file("res://Levels/StaircaseLevel/staircase_level.tscn")
