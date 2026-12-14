extends CanvasLayer

const PULSE_TIME := 0.2
const HIP_TIME := 0.08
const DISAPPEAR_TIME := 0.4

@onready var center: CenterContainer = $Center
@onready var hearts: HBoxContainer = $Center/Hearts


func show_screen(lives: int) -> void:
	var i := 0
	for child in hearts.get_children():
		child.visible = i < lives
		i += 1
	center.show()


func lose_heart() -> void:
	var heart: Control = null
	for child in hearts.get_children():
		if child.visible:
			heart = child
	if heart == null:
		center.hide()
		return

	heart.pivot_offset = heart.size / 2.0
	var tween := create_tween()

	var up := heart.scale * 1.3
	tween.set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_SINE)
	tween.tween_property(heart, "scale", up, PULSE_TIME)
	tween.tween_property(heart, "scale", Vector2.ONE, PULSE_TIME)

	for _i in 2:
		tween.tween_property(heart, "modulate:a", 0.0, HIP_TIME)
		tween.tween_property(heart, "modulate:a", 1.0, HIP_TIME)

	tween.set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_BACK)
	tween.tween_property(heart, "scale", Vector2.ZERO, DISAPPEAR_TIME)
	tween.parallel().tween_property(heart, "rotation", TAU, DISAPPEAR_TIME)

	await tween.finished
	center.hide()
