extends Node2D

func _ready():
	GameManager.fire_lit.connect(_on_fire_lit)
	GameManager.object_window_clicked.connect(_on_object_window_clicked)
	GameManager.object_cabinet_clicked.connect(_on_object_cabinet_clicked)

func _on_right_button_2_pressed() -> void:
	#get_tree().change_scene_to_packed(SceneManager.BED_SCENE)
	get_tree().root.get_node("SceneManager").switch_scene("bed")

func _on_left_button_2_pressed() -> void:
	get_tree().root.get_node("SceneManager").switch_scene("desk")
	#get_tree().change_scene_to_file("res://Scenes/fire_wall_node_2d.tscn")

func _on_fire_lit():
	$DarkRoomOverlay.visible = false
	#print("The room is brighter")
	
func _on_object_window_clicked():
	$Firefly2.visible = true
	
func _on_object_cabinet_clicked():
	if $Firefly2:
		$Firefly2.visible = false

	var path_follow = $FireflyLantern/Path2D/PathFollow2D
	if path_follow:
		path_follow.visible = true
		path_follow.progress = 0.0
		print("Cabinet Firefly is moving")

		var timer = Timer.new()
		add_child(timer)
		timer.wait_time = 3.0
		timer.one_shot = true
		timer.timeout.connect(_on_cabinet_timer_timeout.bind(timer))
		timer.start()

func _on_cabinet_timer_timeout(timer: Timer) -> void:
	var firefly_sprite = $FireflyLantern/Path2D/PathFollow2D/FireflyLanternSprite
	var lantern_lit = $Cabinet/LanternLit_0_75x
	var glow = $FireflyLantern/Path2D/PathFollow2D/Glow

	if firefly_sprite:
		firefly_sprite.visible = false
	if glow:
		glow.visible = false
	if lantern_lit:
		lantern_lit.visible = true
	print("Firefly reached end, sprite hidden")

	timer.queue_free()
