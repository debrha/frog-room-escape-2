extends Area2D


func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var sprite2 = get_node("FrogEscapeDarkDrawerLargeOpen_2x") as Sprite2D
		if sprite2:
			sprite2.visible = !sprite2.visible  # Toggle visibility
			#print("open big drawer")
