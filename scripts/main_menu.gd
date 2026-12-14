extends Control


func _ready() -> void:
	for button in $VBoxContainer.get_children():
		if button is BaseButton:
			button.mouse_entered.connect(Sfx.play_hover)
			button.focus_entered.connect(Sfx.play_hover)
			button.pressed.connect(Sfx.play_click)


func _on_start_pressed() -> void:
	Global.curses = {}
	Global.max_lives = Global.MAX_LIVES
	Global.run_number = 1
	Global.reset_lives()
	print("new game")
	SceneFade.fade_and_change("res://scenes/node_2d.tscn")


func _on_creds_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Credits.tscn")


func _on_exit_pressed() -> void:
	get_tree().quit()
