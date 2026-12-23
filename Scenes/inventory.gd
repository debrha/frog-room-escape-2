
extends CanvasLayer

@export var inventory_slots: Array[InventorySlot] = []

@onready var inventory:BoxContainer = %Inventory

func _ready():
	inventory_slots.resize(6)
	for i in inventory_slots.size():
		var s = InventorySlot.new(i + 1)
		inventory_slots[i] = s
		inventory.add_child(s)
	
func has_item(item_name: String) -> bool:
	print("has_item ", item_name)
	for s in inventory_slots:
		if !s.is_empty() and s.item.name == item_name:
			return true
	return false
	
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
	return -1
