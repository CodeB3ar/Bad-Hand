extends Control

var _old_speed = 100.0


func _ready() -> void:
	print("game over")

	await get_tree().create_timer(3.0).timeout
	Global.reset_lives()
	SceneFade.fade_and_change("res://scenes/main_menu.tscn")
