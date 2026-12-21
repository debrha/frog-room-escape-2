extends Node2D

func _ready():
	pass

func _on_left_button_5_pressed():
	get_tree().root.get_node("SceneManager").switch_scene("fire")
