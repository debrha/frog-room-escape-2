extends ColorRect

var fire_lit = false
@onready var whistle_timer = $Teapot/WhistleTimer
@onready var whistle_sound = $Teapot/WhistleTimer/TeapotWhistle
@onready var tween = create_tween()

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
		$Teapot.visible = true
		$MetalClank.play()
	var slot: InventorySlot = data["slot"]
	slot.clear()
	heat_teapot()
	
func _on_whistle_timer_timeout():
	if whistle_sound.stream:
		whistle_sound.play()
		$Teapot/WhistleTimer/SteamPuffs.visible = true
		print("Sound playing")
	else:
		print("ERROR: No sound stream assigned")
		
func _on_fire_lit():
	fire_lit = true
	heat_teapot()
	
func heat_teapot():
	if fire_lit:
		whistle_timer.start()
		
