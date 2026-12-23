extends Area2D



func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var sprite = get_node("FrogEscapeDarkLitFireplace_2x") as Sprite2D
		if sprite:
			sprite.visible = !sprite.visible  # Toggle visibility
		GameManager.object_fire_clicked.emit()
		print("fire signal sent")
		$EngyclickFirewoodBurningSound179862.play()
