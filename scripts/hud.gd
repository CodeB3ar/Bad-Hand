extends CanvasLayer

@onready var hearts: HBoxContainer = $Margin/Rows/Hearts


func _ready() -> void:
	Global.lives_changed.connect(_update_lives)
	_update_lives(Global.lives)


func _update_lives(lives: int) -> void:
	var hidden := Global.curse_level(&"heartless") > 0
	var i := 0
	for child in hearts.get_children():
		child.visible = not hidden and i < lives
		i += 1
