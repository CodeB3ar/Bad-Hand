extends Node

signal lives_changed(lives: int)
signal run_changed(run: int)

const MAX_LIVES := 3

const CURSE_POOL := {
	&"heartless": {
		"name": "HEARTLESS", "effect": "NO HEARTS SHOWN",
		"icon": "res://assets/cards/icons/heartless.png",
	},
	&"mirror_world": {
		"name": "MIRROR WORLD", "effect": "KEYS SWAP",
		"icon": "res://assets/cards/icons/mirror_world.png",
	},
	&"head_wind": {
		"name": "HEAD WIND", "effect": "WIND +25 PX/S",
		"icon": "res://assets/cards/icons/head_wind.png",
	},
	&"nausea": {
		"name": "NAUSEA", "effect": "THE VIEW ROLLS",
		"icon": "res://assets/cards/icons/nausea.png",
	},
	&"tunnel_vision": {
		"name": "TUNNEL VISION", "effect": "ZOOM 5.0X",
		"icon": "res://assets/cards/icons/tunnel_vision.png",
	},
	&"vignette": {
		"name": "VIGNETTE", "effect": "DARK EDGES",
		"icon": "res://assets/cards/icons/vignette.png",
	},
	&"fragile": {
		"name": "FRAGILE", "effect": "TWO HEARTS",
		"icon": "res://assets/cards/icons/fragile.png",
	},
	&"slippery_soles": {
		"name": "SLIPPERY SOLES", "effect": "SLOW STOPS",
		"icon": "res://assets/cards/icons/slippery_soles.png",
	},
	&"heavy_feet": {
		"name": "HEAVY FEET", "effect": "GRAVITY +15%",
		"icon": "res://assets/cards/icons/heavy_feet.png",
	},
	&"colour_storm": {
		"name": "COLOUR\nSTORM", "effect": "WHITE STROBES",
		"icon": "res://assets/cards/icons/colour_storm.png",
	},
}

var run_number := 1
var lives := MAX_LIVES

# ask about this
var max_lives := MAX_LIVES

var curses := {}


func lose_life() -> bool:
	lives -= 1
	lives_changed.emit(lives)
	print("lives: ", lives)
	if lives <= 0:
		get_tree().change_scene_to_file("res://scenes/game_over.tscn")
		return true
	return false


func reset_lives() -> void:
	lives = max_lives
	lives_changed.emit(lives)


func next_run() -> void:
	run_number += 1
	run_changed.emit(run_number)


func curse_level(id: StringName) -> int:
	return int(curses.get(id, 0))


func pick_curse(id: StringName) -> int:
	var level := 1
	if curses.has(id):
		level = mini(int(curses[id]) + 1, 2)
	curses[id] = level
	print("picked curse: " + str(id))
	if id == &"fragile":
		max_lives = MAX_LIVES - level
	return level
