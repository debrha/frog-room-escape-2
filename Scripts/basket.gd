extends Area2D



func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var sprite = get_node("FrogEscapeBasketClosed_2x") as Sprite2D
		var sprite1 = get_node("FrogEscapeBasketOpen_2x") as Sprite2D
		if sprite and sprite1:
			sprite.visible = !sprite.visible  # Toggle visibility
			sprite1.visible = !sprite1.visible  # Toggle visibility
