extends Area2D

var _dying := false


func _card_screen_open() -> bool:
	var reveal := get_parent().get_node_or_null("CardReveal")
	return reveal != null and reveal.visible


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_K or event.physical_keycode == KEY_K:
			restart()


func _on_body_entered(_body: Node2D) -> void:
	restart()


func restart() -> void:
	if _dying or _card_screen_open():
		return
	_dying = true
	print("player died")

	var player = get_tree().get_first_node_in_group("player")
	if player != null:
		await player.die()

	var screen = get_parent().get_node_or_null("DeathScreen")
	if screen != null:
		screen.show_screen(Global.lives)
		await screen.lose_heart()

	if Global.lose_life():
		return
	SceneFade.fade_and_restart()
