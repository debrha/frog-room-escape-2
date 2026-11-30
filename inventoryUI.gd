extends Control

@onready var grid_container: GridContainer = $Panel/GridContainer
@onready var inventory_button: Button = $InventoryButton
@onready var inventory_manager: Node = $InventoryManager  # Reference to the Inventory node

var inventory: Inventory  # Declare the variable with the Inventory type

func _ready():
	inventory_button.pressed.connect(toggle_inventory)
	inventory.inventory_updated.connect(update_inventory_display)
	hide()  # Start hidden

# Toggle the inventory visibility
func toggle_inventory() -> void:
	if visible:
		hide()
	else:
		show()
		update_inventory_display()

# Update the UI to reflect the current inventory
func update_inventory_display() -> void:
	# Clear existing items
	for child in grid_container.get_children():
		child.queue_free()

	# Add items to the grid
	for item in inventory.items:
		var item_button = Button.new()
		item_button.text = item["name"]
		if item["icon"]:
			item_button.icon = item["icon"]
		grid_container.add_child(item_button)

# Add an item to the inventory (called from the player)
#func add_item_to_inventory(item_name: String, icon: Texture2D = null) -> void:
	#inventory.add_item(item_name, icon)
