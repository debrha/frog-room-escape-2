extends Node2D

func _on_left_button_4_pressed():
	get_tree().root.get_node("SceneManager").switch_scene("desk")
