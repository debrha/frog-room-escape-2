extends Node

var scenes = {}
var current_scene: Node

# Track the state of the window
var is_window_open = false

const SCENE_PATHS = {
	"bed": "res://Scenes/bed_wall_node_2d.tscn",
	"door": "res://Scenes/door_wall_node_2d.tscn",
	"fire": "res://Scenes/fire_wall_node_2d.tscn",
	"desk": "res://Scenes/desk_wall_node_2d.tscn",
	"desktop": "res://Scenes/desk_close_up.tscn",
	"chair": "res://Scenes/ChairCloseup.tscn",
	"title": "res://Scenes/title.tscn"
}

func _ready():
	GameManager.fire_lit.connect(_on_fire_lit)
	GameManager.object_window_clicked.connect(_on_object_window_clicked)
	
	for scene_name in SCENE_PATHS:
		print("Loading scene ", scene_name)
		var packed_scene = load(SCENE_PATHS[scene_name])
		var instance = packed_scene.instantiate()

		add_child(instance)

		instance.hide()
		instance.process_mode = Node.PROCESS_MODE_DISABLED

		scenes[scene_name] = instance

	switch_scene("title")


func switch_scene(scene_name: String):
	print("Switching to ", scene_name)
	if current_scene:
		current_scene.hide()
		current_scene.process_mode = Node.PROCESS_MODE_DISABLED

	current_scene = scenes[scene_name]

	current_scene.show()
	current_scene.process_mode = Node.PROCESS_MODE_INHERIT
	
func _on_fire_lit():
	$FireSound.play()
	
func _on_object_window_clicked():
	# Toggle the state
	is_window_open = !is_window_open
	
	if is_window_open:
		# Play outside sound when window is opened
		$OutsideSound.play()
	else:
		# Stop outside sound when window is closed
		$OutsideSound.stop()
