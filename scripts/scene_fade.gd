extends CanvasLayer

const FADE_TIME := 0.3


func fade_and_restart() -> void:
	await _to_black()
	get_tree().reload_current_scene()
	await _to_clear()


func fade_and_change(scene_path: String) -> void:
	await _to_black()
	get_tree().change_scene_to_file(scene_path)
	await get_tree().process_frame
	await _to_clear()


func _to_black() -> void:
	$Fade.mouse_filter = Control.MOUSE_FILTER_STOP
	var tween := create_tween()
	tween.tween_property($Fade, "modulate:a", 1.0, FADE_TIME)
	await tween.finished


func _to_clear() -> void:
	var tween := create_tween()
	tween.tween_property($Fade, "modulate:a", 0.0, FADE_TIME)
	await tween.finished
	$Fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
