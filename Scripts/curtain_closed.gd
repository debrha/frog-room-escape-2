extends Area2D



func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		get_viewport().set_input_as_handled() 
		visible = false
		$SpinopelOpenTheCurtain644956.play()
