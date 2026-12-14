extends CanvasLayer

const TOUCH_FEATURES := ["android", "ios", "web_android", "web_ios"]


func _ready() -> void:
	var touch := _is_touch_device()
	for child in get_children():
		if child is TouchScreenButton:
			child.visible = touch


func _is_touch_device() -> bool:
	for feature in TOUCH_FEATURES:
		if OS.has_feature(feature):
			return true
	return false
