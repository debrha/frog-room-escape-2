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
			$FreesoundCommunityLakeAtNight77036.play()
		#Switch to second firefly animation when window opens. Maybe try having this script
		#emit a signal to GameManager, and then have a script on Firefly pick it up and swap
		#var node3 = get_node("/root/DeskWallNode2d/Firefly/Path2D") as Path2D
		#var node4 = get_node("/root/DeskWallNode2d/Firefly/Path2DInside") as Path2D
		#if node3 and node4:
			#node3.visible = false
			#node4.visible = true
