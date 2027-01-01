extends Area2D

signal object_clicked(item_name: String)

var has_teapot_hot = true
var is_whistling = false

func _ready():
	# Connect the input_event signal to handle clicks
	connect("input_event", _on_input_event)

# Handle mouse clicks
func _on_input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		print("teapot hot pressed")
		if has_teapot_hot:
			InventoryUi.add_item_to_slot("teapot_hot")
			emit_signal("object_clicked", "teapot_hot")  # Emit the signal if needed
			has_teapot_hot = false
			queue_free()  # Remove the object from the scene
