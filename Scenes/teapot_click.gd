extends Area2D



func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var sprite = get_node("Teapot") as Sprite2D
		if sprite:
			$MetalClank.play()
			sprite.visible = false
			queue_free()
			InventoryUi.add_item_to_slot("teapot")

		GameManager.object_teapot_clicked.emit()
