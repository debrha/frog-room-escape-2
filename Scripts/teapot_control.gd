extends ColorRect

var completed = false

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
	var slot: InventorySlot = data["slot"]
	slot.clear()
	
