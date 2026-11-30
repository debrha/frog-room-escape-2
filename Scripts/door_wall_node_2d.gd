extends Node2D




func _on_right_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/bed_wall_node_2d.tscn")



func _on_left_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/fire_wall_node_2d.tscn")
