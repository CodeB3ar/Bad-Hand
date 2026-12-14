extends Area2D

var game_over: bool = false

@onready var card_reveal := get_parent().get_node("CardReveal")


func _on_body_entered(body: Node2D) -> void:
	if game_over:
		return
	if not body.is_in_group("player"):
		return
	game_over = true
	print("got the coin")
	body.set_physics_process(false)
	card_reveal.activate()
