extends CanvasLayer

const DEAL := &"deal"

@onready var deal: AnimationPlayer = $DealPlayer
@onready var cards: Control = $Cards

var _deal_base: Animation
var _slot_gap := 0.0


func _ready() -> void:
	visible = false
	_deal_base = deal.get_animation(DEAL).duplicate()
	_slot_gap = cards.get_child(1).position.x - cards.get_child(0).position.x
	for card in cards.get_children():
		card.card_clicked.connect(_on_card_clicked)
		card.card_flipped.connect(_on_card_flipped.bind(card))
		card.card_hovered.connect(Sfx.play_hover)
		card.pressed.connect(Sfx.play_click)
		card.is_front_face = false


func activate() -> void:
	visible = true
	_deal_cards()
	deal.play(DEAL)
	print("dealing cards")


func _cards_left() -> Array:
	var ids := []
	for id in Global.CURSE_POOL.keys():
		if Global.curse_level(id) < 2:
			ids.append(id)
	if ids.is_empty():
		ids = Global.CURSE_POOL.keys()
	ids.shuffle()
	return ids


func _deal_cards() -> void:
	var ids := _cards_left()
	var shown := mini(ids.size(), cards.get_child_count())
	var anim: Animation = _deal_base.duplicate()
	var list := cards.get_children()
	for i in list.size():
		var card: Card = list[i]
		card.visible = false
		if i < shown:
			card.set_meta(&"curse_id", ids[i])
			card.position.x = _slot_x(i, shown, card.size.x)
		else:
			card.set_meta(&"curse_id", &"")
			_remove_tracks(anim, card)
	deal.stop()
	deal.get_animation_library(&"").add_animation(DEAL, anim)


func _slot_x(index: int, shown: int, width: float) -> float:
	var screen_mid := get_viewport().get_visible_rect().size.x * 0.5
	return screen_mid + (index - (shown - 1) * 0.5) * _slot_gap - width * 0.5


func _remove_tracks(anim: Animation, card: Card) -> void:
	var prefix := "%s/%s:" % [cards.name, card.name]
	for t in range(anim.get_track_count() - 1, -1, -1):
		if str(anim.track_get_path(t)).begins_with(prefix):
			anim.remove_track(t)


func _on_card_flipped(front: bool, card: Card) -> void:
	if not front:
		return
	var id: StringName = card.get_meta(&"curse_id", &"")
	if id.is_empty():
		return
	_show_card(card, id)


func _show_card(card: Card, id: StringName) -> void:
	var name_label := card.find_child("Name", true, false) as Label
	var tries := 0
	# no idea why this works but it does
	while name_label == null and tries < 40:
		await get_tree().process_frame
		name_label = card.find_child("Name", true, false) as Label
		tries += 1
	if name_label == null:
		return

	var data: Dictionary = Global.CURSE_POOL[id]
	name_label.text = data["name"]
	var effect := card.find_child("Effect", true, false) as Label
	if effect != null:
		effect.text = data["effect"]
	var icon := card.find_child("Icon", true, false) as TextureRect
	if icon != null:
		icon.texture = load(data["icon"])
	var pip := card.find_child("Pip2", true, false) as Panel
	if pip != null:
		pip.visible = Global.curse_level(id) > 0


func _on_card_clicked(card: Card) -> void:
	var id: StringName = card.get_meta(&"curse_id", &"")
	print("picked card: " + str(id))
	if not id.is_empty():
		Global.pick_curse(id)
	Global.next_run()
	Global.reset_lives()
	cards.hide()
	visible = false
	SceneFade.fade_and_restart()
