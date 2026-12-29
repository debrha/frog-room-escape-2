extends Node2D

enum { STATE_IDLE, STATE_OUTSIDE, STATE_INSIDE }
var state = STATE_IDLE

func _ready():
	GameManager.object_clicked.connect(_on_object_clicked)
	GameManager.object_fire_clicked.connect(_on_object_fire_clicked)
	GameManager.object_window_clicked.connect(_on_object_window_clicked)

func _process(delta):
	if state == STATE_OUTSIDE:
		var pf = $Firefly/Path2D/FireflyPathFollow2D
		var speed = 0.15

		# Slow down on the last loop (after 0.5 progress)
		if pf.progress_ratio >= 0.5:
			speed = 0.075  # half speed

		pf.progress_ratio += delta * speed

		if pf.progress_ratio >= 1.0:
			print("Firefly is in")
			$Firefly/Path2D/FireflyPathFollow2D/FireflyOutside.visible = false
			$Firefly/Path2D/FireflyPathFollow2D/Glow.visible = false
			$FireflyInside/Path2DInside/PathFollow2D/FireflyInside.visible = true
			$FireflyInside/Path2DInside/PathFollow2D/Glow2.visible = true
			state = STATE_INSIDE

	if state == STATE_INSIDE:
		var pf2 = $FireflyInside/Path2DInside/PathFollow2D
		pf2.progress_ratio += delta * 0.15

func _on_right_button_1_pressed():
	get_tree().root.get_node("SceneManager").switch_scene("door")

func _on_left_button_1_pressed():
	get_tree().root.get_node("SceneManager").switch_scene("fire")

func _on_object_clicked():
	$TeapotClick/Teapot.visible = false

func _on_object_fire_clicked():
	$DarkRoomOverlay.visible = false
	#print("The room is brighter")

func _on_object_window_clicked():
	var pf = $Firefly/Path2D/FireflyPathFollow2D
	pf.loop = false
	if pf.progress_ratio < 1.0:
		state = STATE_OUTSIDE
	else:
		print("Firefly is in")
		$Firefly/Path2D/FireflyPathFollow2D/FireflyOutside.visible = false
		$FireflyInside/Path2DInside/PathFollow2D/FireflyInside.visible = true
		state = STATE_INSIDE
