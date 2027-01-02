extends ColorRect

var completed = false
var has_letter = false

func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	if completed:
		return false
	
	# Check if the sibling Teacup is steaming
	if not _is_teacup_steaming():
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

func _is_teacup_steaming() -> bool:
	# Get the sibling Teacup node
	var teacup = get_parent().get_node_or_null("Teacup")
	if teacup:
		# Check if the steam node is visible
		var steam = teacup.get_node_or_null("TeacupSteamPuffs")
		if steam:
			return steam.visible
	return false
