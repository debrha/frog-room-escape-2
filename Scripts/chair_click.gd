extends Area2D

func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			get_tree().root.get_node("SceneManager").switch_scene("ChairCloseup")
	#get_tree().change_scene_to_file("res://Scenes/fire_wall_node_2d.tscn")
