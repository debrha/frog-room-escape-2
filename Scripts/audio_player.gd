extends Node

func play_sfx(path: String):
	$AudioStreamPlayer.stream = load("$FireSound")
	$AudioStreamPlayer.play()
