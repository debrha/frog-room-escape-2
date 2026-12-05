extends Control

@export var inventory: Inventory
@export var slot_scene: PackedScene

@onready var grid: GridContainer = $GridContainer

func _ready() -> void:
	inventory.inventory_changed.connect(_refresh)
	#_refresh()
	
func _refresh() -> void:
	# Clear existing UI slots
	for child in grid.get_children():
		child.queue_free()
		
	# Rebuild from data
	for slot in inventory.slots:
		#var ui_slot: InventoryUISlot = slot_scene.instantiate()
		ui_slot.set_slot_data(slot)
		grid.add_child(ui_slot)
