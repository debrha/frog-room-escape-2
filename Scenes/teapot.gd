extends Sprite2D


func _ready():
	var parent = get_parent()
	var whistle_sound = parent.get_node("WhistleSound")
	
	await get_tree().create_timer(5.0).timeout
	print("Timeout!")
	whistle_sound.play()
	shake_teapot()


func shake_teapot():
	var original_position = position
	var tween = create_tween()

	for i in range(6):
		var offset = Vector2(randf() * 4 - 2, randf() * 4 - 2)
		tween.tween_property(self, "position", offset, 0.05)

	tween.tween_property(self, "position", original_position, 0.1)
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_OUT)
