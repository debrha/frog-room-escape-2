extends Node2D

func _ready():
	GameManager.object_fire_clicked.connect(_on_object_fire_clicked)

func _on_right_button_2_pressed() -> void:
	#get_tree().change_scene_to_packed(SceneManager.BED_SCENE)
	get_tree().root.get_node("SceneManager").switch_scene("bed")

func _on_left_button_2_pressed() -> void:
	get_tree().root.get_node("SceneManager").switch_scene("desk")
	#get_tree().change_scene_to_file("res://Scenes/fire_wall_node_2d.tscn")

func _on_object_fire_clicked():
	$DarkRoomOverlay.visible = false
	print("The room is brighter")
