extends ColorRect

var completed = false
var has_letter = false

func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	if completed:
		return false
	var item_name = data["item"].name
	return item_name == "Letter"

func _drop_data(_at_position: Vector2, data: Variant) -> void:
	var item = data["item"]
	if item.name == "Letter":
	
		get_tree().root.get_node("SceneManager").switch_scene("chair")

		completed = true
	var slot: InventorySlot = data["slot"]
	slot.clear()
