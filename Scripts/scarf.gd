extends Area2D  # Assuming this is a 2D object

#signal object_clicked(item_name: String)

func _ready():
	# Connect the input_event signal to handle clicks
	connect("input_event", _on_input_event)

# Handle mouse clicks
func _on_input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		# Emit the signal with the item's name
		#object_clicked.emit("scarf")  # Replace "sword" with your item's name
		InventoryUi.add_item_to_slot("scarf")
		queue_free()  # Remove the object from the scene (optional)

# Connect the signal to the InventoryUI autoload when the object is added to the scene
#func _enter_tree():
	#object_clicked.connect(InventoryUI.add_item)

# Disconnect the signal when the object is removed
#func _exit_tree():
	#object_clicked.disconnect(InventoryUI.add_item)
