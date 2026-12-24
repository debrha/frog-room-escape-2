extends Node

@onready var bg_music: AudioStreamPlayer = $BGMusic

func play_music():
	bg_music.autoplay
