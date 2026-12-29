extends Node2D

func _ready():
	GameManager.fire_lit.connect(_on_fire_lit)

func _on_right_button_3_pressed() -> void:
	get_tree().root.get_node("SceneManager").switch_scene("desk")
	#get_tree().change_scene_to_file("res://Scenes/door_wall_node_2d.tscn")

func _on_left_button_3_pressed() -> void:
	get_tree().root.get_node("SceneManager").switch_scene("bed")
	#get_tree().change_scene_to_file("res://Scenes/desk_wall_node_2d.tscn")

func _on_fire_lit():
	$DarkRoomOverlay.visible = false
	
	
