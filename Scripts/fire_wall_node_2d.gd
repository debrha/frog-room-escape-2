extends Node2D

func _ready():
	GameManager.object_fire_clicked.connect(_on_object_fire_clicked)

func _on_right_button_3_pressed() -> void:
	get_tree().root.get_node("SceneManager").switch_scene("desk")
	#get_tree().change_scene_to_file("res://Scenes/door_wall_node_2d.tscn")

func _on_left_button_3_pressed() -> void:
	get_tree().root.get_node("SceneManager").switch_scene("bed")
	#get_tree().change_scene_to_file("res://Scenes/desk_wall_node_2d.tscn")

func _on_object_fire_clicked():
	$DarkRoomOverlay.visible = false
	print("The room is brighter")
	
