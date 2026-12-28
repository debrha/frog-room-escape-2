extends ColorRect

var completed = false
@onready var whistle_timer = $Teapot/WhistleTimer
@onready var whistle_sound = $Teapot/WhistleTimer/TeapotWhistle
@onready var tween = create_tween()


func _ready():
	print("Timer wait time:", whistle_timer.wait_time)
	print("Timer one shot:", whistle_timer.one_shot)
	print("Sound stream:", whistle_sound.stream)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	if completed:
		return false
	var item_name = data["item"].name
	return item_name == "Teapot"
	
func _drop_data(_at_position: Vector2, data: Variant) -> void:
	var item = data["item"]
	if item.name == "Teapot":
		$Teapot.visible = true
		$MetalClank.play()
	var slot: InventorySlot = data["slot"]
	slot.clear()
	whistle_timer.start()
	#print("timer started")
	
func _on_whistle_timer_timeout():
	#print("Timer timed out!")
	if whistle_sound.stream:
		whistle_sound.play()
		$Teapot/WhistleTimer/SteamPuffs.visible = true
		print("Sound playing")
	else:
		print("ERROR: No sound stream assigned")
		
