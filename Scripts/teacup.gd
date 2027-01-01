extends ColorRect

var completed = false
var has_cup = false

func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	if completed:
		return false
	var item_name = data["item"].name
	return item_name == "Teapot_Hot"

func _drop_data(_at_position: Vector2, data: Variant) -> void:
	var item = data["item"]
	if item.name == "Teapot_Hot":
		$TeacupSteamPuffs.visible = true  # Show the steam on the cup
		$TeaPour.play()  # Optional: add a pouring sound
		completed = true
	var slot: InventorySlot = data["slot"]
	slot.clear()
