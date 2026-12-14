extends Area2D 

#signal object_clicked(item_name: String)

func _ready():
	# Connect the input_event signal to handle clicks
	connect("input_event", _on_input_event)

# Handle mouse clicks
func _on_input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		InventoryUi.add_item("match")
		#queue_free()  # Remove the object from the scene (optional)
