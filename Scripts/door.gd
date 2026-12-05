extends Area2D



func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		print("Door")
		if InventoryUi.has_item("scarf") and InventoryUi.has_item("staff"):
			var sprite = get_node("FrogEscapeDoorClosed_2x") as Sprite2D
			var sprite1 = get_node("FrogEscapeDoorOpen_0_75x") as Sprite2D
			if sprite and sprite1:
				sprite.visible = !sprite.visible  # Toggle visibility
				sprite1.visible = !sprite1.visible  # Toggle visibility
		else:
			print("Too cold and/or no staff")
