extends Node2D


func _ready():
	GameManager.object_clicked.connect(_on_object_clicked)
	GameManager.object_fire_clicked.connect(_on_object_fire_clicked)

func _on_right_button_1_pressed():
	get_tree().root.get_node("SceneManager").switch_scene("door")
	#get_tree().change_scene_to_file("res://Scenes/fire_wall_node_2d.tscn")



func _on_left_button_1_pressed():
	get_tree().root.get_node("SceneManager").switch_scene("fire")
	

func _on_object_clicked():
	$Teapot.visible = false

func _on_object_fire_clicked():
	$DarkRoomOverlay.visible = false
	print("The room is brighter")
