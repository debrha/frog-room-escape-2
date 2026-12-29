extends Node2D

func _ready():
	GameManager.fire_lit.connect(_on_fire_lit)
	GameManager.object_teapot_clicked.connect(_on_object_teapot_clicked)

func _on_left_button_4_pressed():
	get_tree().root.get_node("SceneManager").switch_scene("desk")


func _on_fire_lit():
	$DarkRoomOverlay.visible = false
	#print("The room is brighter")

func _on_object_teapot_clicked():
	$TeapotTop.visible = false
