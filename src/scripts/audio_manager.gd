extends Node

var music_player = AudioStreamPlayer

func _process(delta: float) -> void:
	pass

func _ready() -> void:
	music_player = AudioStreamPlayer.new()
	add_child(music_player)
	
	# convert audio to bus
	music_player.bus = "Music"
	
func play_music(music_stream):
	if music_player.stream == music_stream and music_player.playing:
		return
	
	music_player.stream = music_stream
	music_player.play()
	
func stop_music():
	music_player.stop()
