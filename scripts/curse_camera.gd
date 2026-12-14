extends Camera2D

const ZOOM_LEVEL_1 := 5.0
const ZOOM_LEVEL_2 := 5.5
const ZOOM_TIME := 0.5

var _nausea := 0
var _time := 0.0


func _ready() -> void:
	_nausea = Global.curse_level(&"nausea")
	var tunnel := Global.curse_level(&"tunnel_vision")
	var target := 0.0
	if tunnel == 1:
		target = ZOOM_LEVEL_1
	elif tunnel > 1:
		target = ZOOM_LEVEL_2
	print("zoom ", target)
	if target > 0.0:
		create_tween().tween_property(self, "zoom", Vector2(target, target), ZOOM_TIME)


func _process(delta: float) -> void:
	if _nausea == 0:
		return
	_time += delta
	var speed := 0.6 if _nausea == 1 else 0.9
	var roll := 2.0 if _nausea == 1 else 3.0
	var push := 0.0 if _nausea == 1 else 4.0
	rotation = deg_to_rad(roll) * sin(_time * TAU * speed)
	offset = Vector2(push * sin(_time * TAU * speed), 0.0)
