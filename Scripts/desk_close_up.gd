extends Node2D

func _ready():
	GameManager.object_fire_clicked.connect(_on_object_fire_clicked)
	GameManager.object_teapot_clicked.connect(_on_object_teapot_clicked)

func _on_left_button_4_pressed():
	get_tree().root.get_node("SceneManager").switch_scene("desk")


func _on_object_fire_clicked():
	$DarkRoomOverlay.visible = false
	#print("The room is brighter")

func _on_object_teapot_clicked():
	$TeapotTop.visible = false
