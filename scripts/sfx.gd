extends Node

const MUSIC := preload("res://assets/audio/music.ogg")
const JUMP := preload("res://assets/audio/jump.ogg")
const HOVER := preload("res://assets/audio/hover.ogg")
const CLICK := preload("res://assets/audio/click.ogg")

var _music := AudioStreamPlayer.new()
var _jump := AudioStreamPlayer.new()
var _hover := AudioStreamPlayer.new()
var _click := AudioStreamPlayer.new()


func _ready() -> void:
	_add(_music, MUSIC, -16.0, 1)
	_add(_jump, JUMP, -6.0, 1)
	_add(_hover, HOVER, -10.0, 4)
	_add(_click, CLICK, -6.0, 4)
	_music.stream.loop = true
	_music.play()
	print("audio ready")


func _add(player: AudioStreamPlayer, stream: AudioStream, volume: float, voices: int) -> void:
	player.stream = stream
	player.volume_db = volume
	player.max_polyphony = voices
	add_child(player)


func play_jump() -> void:
	_jump.play()


func play_hover() -> void:
	_hover.play()


func play_click() -> void:
	_click.play()
