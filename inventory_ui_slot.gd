# inventory_ui_slot.gd
extends PanelContainer

@onready var icon: TextureRect = $Icon
@onready var quantity_label: Label = $QuantityLabel

func set_slot_data(slot: InventorySlot) -> void:
	if slot.is_empty():
		icon.texture = null
		quantity_label.text = ""
	else:
		icon.texture = slot.item.icon
		quantity_label.text = str(slot.quantity) if slot.quantity > 1 else ""
