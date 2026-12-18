extends Control

var rotation_step: float = deg_to_rad(3)
var current_rotation: float = 0.0
var is_positive: bool = true


func _ready():
	mouse_filter = Control.MOUSE_FILTER_STOP


func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		print("Clicked!")
		_toggle_rotation()


func _toggle_rotation() -> void:
	if is_positive:
		current_rotation += rotation_step
	else:
		current_rotation -= rotation_step

	is_positive = not is_positive

	rotation_degrees = rad_to_deg(current_rotation)
	print("Rotated to: ", rad_to_deg(current_rotation), " degrees")
