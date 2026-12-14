# AUTO-GENERATED FILE - DO NOT EDIT MANUALLY
# This file is regenerated when layouts are modified in the Card Layouts panel

class_name LayoutID

const DEFAULT: StringName = &"default"
const DEFAULT_BACK: StringName = &"default_back"
const GAME_CARD_BACK: StringName = &"game_card_back"
const GAME_CARD_FACE: StringName = &"game_card_face"
const GAME_CARD_FACE_1: StringName = &"game_card_face_1"
const GAME_CARD_FACE_2: StringName = &"game_card_face_2"
const GAME_CARD_FACE_3: StringName = &"game_card_face_3"


## Returns all available layout IDs
static func get_all() -> Array[StringName]:
	return [
		DEFAULT,
		DEFAULT_BACK,
		GAME_CARD_BACK,
		GAME_CARD_FACE,
		GAME_CARD_FACE_1,
		GAME_CARD_FACE_2,
		GAME_CARD_FACE_3
	]


## Check if a layout ID is valid
static func is_valid(id: StringName) -> bool:
	return id in get_all()