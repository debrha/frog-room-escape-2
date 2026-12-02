# inventory_slot.gd
class_name InventorySlot
extends Resource

var item: Item = null
var quantity: int = 0

func is_empty() -> bool:
	return item == null
	
func can_stack(new_item: Item) -> bool:
	return item == new_item and quantity < item.max_stack
