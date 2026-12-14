extends CanvasLayer

@onready var vignette: ColorRect = $Vignette
@onready var strobe: ColorRect = $StrobeLayer/Strobe
@onready var flash: ColorRect = $Flash

var _flash_tween: Tween


func _ready() -> void:
	Global.lives_changed.connect(_on_lives_changed)
	_setup_vignette()
	_setup_strobe()


# todo: tidy this later
func _setup_vignette() -> void:
	var level := Global.curse_level(&"vignette")
	vignette.visible = level > 0
	if level > 0:
		var mat := vignette.material as ShaderMaterial
		mat.set_shader_parameter("inner_radius", 0.45 if level == 1 else 0.2)
		mat.set_shader_parameter("alpha", 0.75)


func _setup_strobe() -> void:
	var level := Global.curse_level(&"colour_storm")
	strobe.visible = level > 0
	if level > 0:
		var mat := strobe.material as ShaderMaterial
		mat.set_shader_parameter("speed", 0.75 if level == 1 else 2.0)


func _on_lives_changed(_lives: int) -> void:
	if Global.curse_level(&"heartless") < 2:
		return
	print("heart lost")
	flash.color = Color(1, 0, 0, 0.5)
	if _flash_tween != null:
		_flash_tween.kill()
	_flash_tween = create_tween()
	_flash_tween.tween_property(flash, "color:a", 0.0, 0.3)
