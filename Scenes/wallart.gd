extends Sprite2D

@export var rotate_degrees: float = 15.0
@export var rotate_duration: float = 0.25

var _anim_start_ms: int = -1
var _start_rot: float

func _input_event(viewport: InputEvent, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		print("Click detected on ", name)
		_start_anim()

func _start_anim():
	_anim_start_ms = Time.get_ticks_msec()
	_start_rot = rotation
	print("Starting wiggle on ", name, " from ", rad_to_deg(rotation))

func _process(delta: float) -> void:
	if _anim_start_ms < 0:
		return

	var elapsed: float = (Time.get_ticks_msec() - _anim_start_ms) / 1000.0
	var t: float = clamp(elapsed / rotate_duration, 0.0, 1.0)

	if t >= 1.0:
		rotation = _start_rot + deg_to_rad(rotate_degrees)
		_anim_start_ms = -1
		print("Wiggle complete on ", name)
		return

	var ease: float = 1.0 - pow(1.0 - t, 3)
	rotation = _start_rot + deg_to_rad(rotate_degrees * ease)
