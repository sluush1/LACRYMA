extends Node

# Replace with your song's path
const SHARED_SONG: AudioStream = preload("res://Sound/Map Theme.wav")

var music_player: AudioStreamPlayer

func _ready() -> void:
	music_player = AudioStreamPlayer.new()
	music_player.stream = SHARED_SONG
	add_child(music_player)
