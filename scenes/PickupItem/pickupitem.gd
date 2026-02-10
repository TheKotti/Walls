extends Area2D

@export var item_type: Enums.ITEM_TYPE

# Called when the node enters the scene tree for the first time.
func _ready():
	for item in $Items.get_children():
		item.visible = true
		if item.get_meta('item_type_enum') != item_type:
			item.set_layer_enabled(0, false)
		
	
	if Global.items_received.has(item_type):
		self.queue_free()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass

func _on_body_entered(body):
	if body.is_in_group('Player'):
		Global.items_received.append(item_type)
		if Global.selected_item == Enums.ITEM_TYPE.NOTHING:
			Global.selected_item = item_type
		self.queue_free()
