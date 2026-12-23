extends Area2D 

#signal object_clicked(item_name: String)
var has_match = true

func _ready():
	# Connect the input_event signal to handle clicks
	connect("input_event", _on_input_event)

# Handle mouse clicks
func _on_input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if has_match:
			InventoryUi.add_item_to_slot("match")
			has_match = false
		#queue_free()  # Remove the object from the scene (optional)
		$FreesoundCommunityMatchLightingCandle81020.play()
