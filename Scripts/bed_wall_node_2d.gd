extends Node2D


func _ready():
	 # Play the music if it isn't already playing
	#if not audio_player.is_playing():
		#audio_player.play()
		pass

func _on_right_button_pressed():
	get_tree().root.get_node("SceneManager").switch_scene("fire")
	#get_tree().change_scene_to_file("res://Scenes/desk_wall_node_2d.tscn")

func _on_left_button_pressed():
	get_tree().root.get_node("SceneManager").switch_scene("door")
	#get_tree().change_scene_to_file("res://Scenes/door_wall_node_2d.tscn")
