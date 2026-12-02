class_name Inventory
extends Resource

signal inventory_changed

@export var slots: Array[InventorySlot] = []
@export var max_slots: int = 7

func _init() -> void:
	for i in range(max_slots):
		slots.append(InventorySlot.new())
		
func add_item(new_item: Item, amount: int = 1) -> int:
	# Guard first: a null item crashes on new_item.max_stack below.
	if not new_item:
		return amount

	var remaining := amount

	# First pass: try to stack with existing slots
	for slot in slots:
		if remaining <= 0:
			break
		if slot.can_stack(new_item):
			var space := new_item.max_stack - slot.quantity
			var to_add := mini(remaining, space)
			slot.quantity += to_add
			remaining -= to_add

	# Second pass: fill empty slots
	for slot in slots:
		if remaining <= 0:
			break
		if slot.is_empty():
			slot.item = new_item
			var to_add := mini(remaining, new_item.max_stack)
			slot.quantity = to_add
			remaining -= to_add

	inventory_changed.emit()
	return remaining  # Returns leftover that didn't fit
	
func remove_item(target_item: Item, amount: int = 1) -> bool:
	var remaining := amount
	
	for slot in slots:
		if remaining <= 0:
			break
		if slot.item == target_item:
			var to_remove := mini(remaining, slot.quantity)
			slot.quantity -= to_remove
			remaining -= to_remove
			if slot.quantity <= 0:
				slot.item = null
				slot.quantity = 0
				
	inventory_changed.emit()
	return remaining <= 0  # True if we removed everything requested
