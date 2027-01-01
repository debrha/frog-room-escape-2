extends Area2D


func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		$MetalClank.play()
		var sprite = get_node("Teapot") as Sprite2D
		if sprite:
			sprite.visible = false
			# Wait for sound to finish before removing
			await $MetalClank.finished
			#print("clank")
			queue_free()
		InventoryUi.add_item_to_slot("teapot")
		GameManager.object_teapot_clicked.emit()
