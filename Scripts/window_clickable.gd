extends Area2D



func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var sprite = get_node("FrogEscapeWindowClosed21_0_75x") as Sprite2D
		var sprite2 = get_node("FrogEscapeWindowOpen2_0_75x") as Sprite2D
		if sprite and sprite2:
			sprite.visible = !sprite.visible # Toggle visibility
			sprite2.visible = !sprite2.visible
			GameManager.object_window_clicked.emit()
			print("window signal sent")
			$WindowOpen.play()
			#$FreesoundCommunityLakeAtNight77036.play()
