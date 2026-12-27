extends ColorRect

var completed = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	if completed:
		return false
	var item_name = data["item"].name
	return item_name == "Key"
	
func _drop_data(_at_position: Vector2, data: Variant) -> void:
	var item = data["item"]
	if item.name == "Key":
		add_wood(item.icon)
		$FreesoundCommunityWoodImpact84721.play()
		
	elif item.name == "Match":
		light_lamp()
	var slot: InventorySlot = data["slot"]
	slot.clear()
	
func light_lamp() -> void:
	GameManager.object_cabinet_clicked.emit()
	completed = true
	get_node("").visible = true
