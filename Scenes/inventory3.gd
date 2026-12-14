
extends CanvasLayer  # This ensures the UI is visible

@export var inventory_slots: Array = []  # Array to hold inventory slots
var inventory_items: Array = []  # Array to track items

func _ready():
	pass
	
func has_item(item_name: String) -> bool:
	print("has_item ", item_name)
	return inventory_items.has(item_name)
	
func add_item(item_name: String):
	if inventory_items.size() < inventory_slots.size():
		inventory_items.append(item_name)
		update_inventory_display()
	else:
		print("Inventory full!")
		
	print("Adding item: ", item_name)
	var item:Item = load("res://" + item_name + ".tres")
	print("Added ", item.name)
	var num_items = inventory_items.size()
	var slot_offset = (num_items - 1) * 125
	var scarf_sprite = Sprite2D.new()
	scarf_sprite.texture = item.icon
	scarf_sprite.position = Vector2i(1820, 100 + slot_offset)
	var s = 0.5
	scarf_sprite.scale = Vector2(s, s)
	add_child(scarf_sprite)
	# Your inventory logic here
	
func update_inventory_display():
	for i in range(inventory_items.size()):
		var _slot = inventory_slots[i]
		var item_name = inventory_items[i]
		print("Slot ", i, " now has: ", item_name)
		# Update the slot's texture or text here
		
		
