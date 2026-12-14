extends Label

var debug_mode = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.run_changed.connect(_update)
	_update(Global.run_number)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass # Replace with function body.


func _update(run: int) -> void:
	text = "RUN %s" % run
	print("run ", run)
