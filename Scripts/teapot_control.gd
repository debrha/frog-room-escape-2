extends ColorRect

var fire_lit = false
var teapot_placed = false

@onready var whistle_timer =$TeapotHot/WhistleTimer
@onready var whistle_sound = $TeapotHot/WhistleTimer/TeapotWhistle

func _ready():
	GameManager.fire_lit.connect(_on_fire_lit)
	print("Timer wait time:", whistle_timer.wait_time)
	print("Timer one shot:", whistle_timer.one_shot)
	print("Sound stream:", whistle_sound.stream)

func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	var item_name = data["item"].name
	return item_name == "Teapot"

func _drop_data(_at_position: Vector2, data: Variant) -> void:
	var item = data["item"]
	if item.name == "Teapot":
		$TeapotHot.visible = true
		$MetalClank.play()
		var slot: InventorySlot = data["slot"]
		slot.clear()
		teapot_placed = true
		heat_teapot()

func _on_whistle_timer_timeout():
	if whistle_sound.stream:
		whistle_sound.play()
		$TeapotHot/SteamPuffs.visible = true
		print("Sound playing")
		# Tell the teapot it's whistling so it can be clicked
		if $TeapotHot.has_method("set_whistling_state"):
			$TeapotHot.set_whistling_state(true)
	else:
		print("ERROR: No sound stream assigned")

func _on_fire_lit():
	fire_lit = true
	heat_teapot()

func heat_teapot():
	if fire_lit and teapot_placed:
		whistle_timer.start()
