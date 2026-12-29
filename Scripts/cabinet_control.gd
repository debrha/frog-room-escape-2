extends ColorRect

signal key_used()
var completed = false
	
func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	if completed:
		return false
	var item_name = data["item"].name
	return item_name == "Key"
	
func _drop_data(_at_position: Vector2, data: Variant) -> void:
	var item = data["item"]
	if item.name == "Key":
		var slot: InventorySlot = data["slot"]
		slot.clear()
		completed = true
		key_used.emit()
