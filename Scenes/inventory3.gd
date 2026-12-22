
extends CanvasLayer  # This ensures the UI is visible

@export var inventory_slots: Array[InventorySlot] = []  # Array to hold inventory slots
var inventory_items: Array = []  # Array to track items

@onready var _inventory:BoxContainer = %Inventory

func _ready():
	inventory_slots.resize(6)
	for i in inventory_slots.size():
		var s = InventorySlot.new(i + 1)
		inventory_slots[i] = s
		_inventory.add_child(s)
	
func has_item(item_name: String) -> bool:
	print("has_item ", item_name)
	return inventory_items.has(item_name)
	
func add_item_to_slot(item_name: String):
	print("Adding item to slot: ", item_name)
	var item:Item = load("res://Resources/" + item_name + ".tres")
	var idx = next_slot()
	if (idx != -1):
		inventory_slots[idx].set_item(item)
		print("Added ", item.name)
	else:
		print("Inventory full!")
	
func next_slot() -> int:
	for i in inventory_slots.size():
		if inventory_slots[i].is_empty():
			return i
	print("Full inventory")
	return -1
	
# deprecated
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
	var item_sprite = Sprite2D.new()
	item_sprite.texture = item.icon
	item_sprite.position = Vector2i(1824, 100 + slot_offset)
	var s = 0.5
	item_sprite.scale = Vector2(s, s)
	add_child(item_sprite)
	
func update_inventory_display():
	for i in range(inventory_items.size()):
		var _slot = inventory_slots[i]
		var item_name = inventory_items[i]
		print("Slot ", i, " now has: ", item_name)
		# Update the slot's texture or text here
		
		
