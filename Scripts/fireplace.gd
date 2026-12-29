extends ColorRect

var completed = false
var has_wood = false
	
func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	if completed:
		return false
	var item_name = data["item"].name
	if has_wood:
		return item_name == "Match"
	return item_name == "Firewood"
	
func _drop_data(_at_position: Vector2, data: Variant) -> void:
	var item = data["item"]
	if item.name == "Firewood":
		add_wood(item.icon)
		$FreesoundCommunityWoodImpact84721.play()
		
	elif item.name == "Match":
		light_fireplace()
	var slot: InventorySlot = data["slot"]
	slot.clear()
	
func add_wood(wood: Texture2D) -> void:
	has_wood = true
	var wood_sprite = Sprite2D.new()
	wood_sprite.texture = wood
	var s = 0.72
	wood_sprite.scale = Vector2(s, s)
	wood_sprite.position = Vector2(125, 250)
	add_child(wood_sprite)
	
func light_fireplace() -> void:
	completed = true
	get_node("FrogEscapeDarkLitFireplace_2x").visible = true
	GameManager.fire_lit.emit()
