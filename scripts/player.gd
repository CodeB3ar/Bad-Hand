extends CharacterBody2D

const SPEED = 100.0
const JUMP_VELOCITY = -240.0

const DEATH_PAUSE = 1.0
const DEATH_TIME = 1.0

const GRAVITY_PER_LEVEL = 0.15
const WIND_PER_LEVEL = 25.0
const WIND_LEVEL_2 = 45.0
const SLIDE_STOP = [0.0, 300.0, 150.0]

var dead := false

var _gravity_scale := 1.0
var _wind := 0.0
var _slide := 0.0
var _mirror := false

@onready var sprite := $AnimatedSprite2D


func _ready() -> void:
	add_to_group("player")
	_gravity_scale = 1.0 + GRAVITY_PER_LEVEL * Global.curse_level(&"heavy_feet")
	_wind = WIND_LEVEL_2 if Global.curse_level(&"head_wind") > 1 else WIND_PER_LEVEL * Global.curse_level(&"head_wind")
	_slide = SLIDE_STOP[Global.curse_level(&"slippery_soles")]
	_mirror = Global.curse_level(&"mirror_world") > 0


func _physics_process(delta: float) -> void:
	if dead:
		return

	if not is_on_floor():
		velocity += get_gravity() * _gravity_scale * delta

	# stop the double jump here
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		Sfx.play_jump()

	var direction := 0.0
	if _mirror:
		direction = Input.get_axis("move_right", "move_left")
	else:
		direction = Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
	elif _slide > 0.0:
		velocity.x = move_toward(velocity.x, 0, _slide * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	if not (is_on_floor() and is_zero_approx(direction)):
		velocity.x += _wind

	if not is_zero_approx(velocity.x):
		if velocity.x > 0.0:
			sprite.scale.x = 1.0
		else:
			sprite.scale.x = -1.0

	move_and_slide()

	var animation := get_new_animation()
	if animation != sprite.animation:
		sprite.play(animation)


func get_new_animation() -> String:
	var animation_new: String
	if is_on_floor():
		if absf(velocity.x) > 0.1:
			animation_new = "run"
		else:
			animation_new = "idle"
	else:
		if velocity.y > 0.0:
			animation_new = "falling"
		else:
			animation_new = "jumping"
	return animation_new


func die() -> void:
	dead = true
	velocity = Vector2.ZERO
	print("dead")
	await get_tree().create_timer(DEATH_PAUSE).timeout
	await _die_throes().finished


func _die_throes() -> Tween:
	sprite.rotation = 0.0
	var y0 := position.y
	var move := create_tween()
	move.tween_property(self, "position:y", y0 - 14.0, DEATH_TIME * 0.3) \
		.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	move.tween_property(self, "position:y", y0 + 64.0, DEATH_TIME * 0.7) \
		.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	var spin := create_tween()
	spin.tween_property(sprite, "rotation", deg_to_rad(160.0), DEATH_TIME)
	var fade := create_tween()
	fade.tween_interval(DEATH_TIME * 0.6)
	fade.tween_property(sprite, "modulate:a", 0.0, DEATH_TIME * 0.4)
	return fade
