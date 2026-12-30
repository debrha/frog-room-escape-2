extends Node2D

func _ready() -> void:
	pass

func _on_play_button_pressed() -> void:
	#get_tree().change_scene_to_packed(SceneManager.BED_SCENE)
	get_tree().root.get_node("SceneManager").switch_scene("bed")
