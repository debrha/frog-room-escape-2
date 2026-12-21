extends Area2D



func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var sprite = get_node("CabinetEmptyDark") as Sprite2D
		if sprite:
			sprite.visible = !sprite.visible  # Toggle visibility
			GameManager.object_cabinet_clicked.emit()
			print("cabinet signal sent")
