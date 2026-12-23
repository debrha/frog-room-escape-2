extends Area2D

var rotation_step := 0

func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var sprite = get_node("Portrait2_0_75x") as Sprite2D
		if sprite:
			rotation_step = (rotation_step + 1) % 3
			match rotation_step:
				0:
					sprite.rotation_degrees = 0
				1:
					sprite.rotation_degrees = 3
				2:
					sprite.rotation_degrees = -3
			#print("Wall art touched")
			$"../FrictionSmall".play()
