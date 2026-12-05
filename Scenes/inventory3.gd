
extends CanvasLayer  # This ensures the UI is visible

@export var inventory_slots: Array = []  # Array to hold inventory slots
var inventory_items: Array = []  # Array to track items

func _ready():
	pass
	
func add_item(item_name: String):
	if inventory_items.size() < inventory_slots.size():
		inventory_items.append(item_name)
		update_inventory_display()
	else:
		print("Inventory full!")
		
	print("Adding item: ", item_name)  # Debug line
	# Your inventory logic here
	
func update_inventory_display():
	for i in range(inventory_items.size()):
		var _slot = inventory_slots[i]
		var item_name = inventory_items[i]
		print("Slot ", i, " now has: ", item_name)
		# Update the slot's texture or text here
