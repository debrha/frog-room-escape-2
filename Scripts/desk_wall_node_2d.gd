extends Node2D


func _ready():
	GameManager.object_clicked.connect(_on_object_clicked)
	GameManager.object_fire_clicked.connect(_on_object_fire_clicked)
	GameManager.object_window_clicked.connect(_on_object_window_clicked)

func _on_right_button_1_pressed():
	get_tree().root.get_node("SceneManager").switch_scene("door")
	#get_tree().change_scene_to_file("res://Scenes/fire_wall_node_2d.tscn")



func _on_left_button_1_pressed():
	get_tree().root.get_node("SceneManager").switch_scene("fire")
	

func _on_object_clicked():
	$TeapotClick/Teapot.visible = false

func _on_object_fire_clicked():
	$DarkRoomOverlay.visible = false
	print("The room is brighter")
	
func _on_object_window_clicked():
	var path_follow = $Firefly/Path2D/FireflyPathFollow2D
	var path_follow2 = $FireflyInside/Path2DInside/PathFollow2D
	
	path_follow.loop = false
	
	# Fixed: use dot notation for property access, not space-separated
	if path_follow.progress_ratio == 1.0:
		$Firefly/Path2D/FireflyPathFollow2D/FireflyOutside.visible = false
		$FireflyInside/Path2DInside/PathFollow2D/FireflyInside.visible = true
		path_follow2.progress = 0.0
		print("Firefly is in")
