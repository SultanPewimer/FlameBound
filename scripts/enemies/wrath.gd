extends CharacterBody2D

@export var chase_speed: float = 76.0
@export var fear_radius: float = 180.0
@export_range(0.01, 1.0) var minimum_speed_factor: float = 0.15

var target: FlamePlayer
var active: bool = false
var afraid: bool = false
var fear_reaction_cooldown: float = 0.0

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var contact_area: Area2D = $ContactArea


func set_active(enabled: bool) -> void:
	active = enabled
	velocity = Vector2.ZERO
	if not enabled:
		afraid = false
		sprite.pause()


func _physics_process(delta: float) -> void:
	if not active or not is_instance_valid(target) or not target.controls_enabled:
		return
	var offset := target.global_position - global_position
	var distance := offset.length()
	fear_reaction_cooldown = maxf(0.0, fear_reaction_cooldown - delta)
	var carrying := target.state == FlamePlayer.State.CARRYING_CANDLE
	# Hysteresis keeps jitter around the radius from retriggering the reaction.
	if carrying and distance < fear_radius:
		if not afraid and fear_reaction_cooldown <= 0.0:
			AudioManager.play_wrath_fear()
			fear_reaction_cooldown = 3.0
		afraid = true
	elif not carrying or distance > fear_radius + 20.0:
		afraid = false
	var speed_factor := 1.0
	if target.state == FlamePlayer.State.CARRYING_CANDLE:
		# Continuous slowdown: normal at the aura edge, slowest next to the flame.
		speed_factor = lerpf(minimum_speed_factor, 1.0, clampf(distance / fear_radius, 0.0, 1.0))
	velocity = offset.normalized() * chase_speed * speed_factor
	if absf(offset.x) > absf(offset.y):
		sprite.flip_h = offset.x < 0.0
		sprite.play(&"chase_side")
	else:
		sprite.flip_h = false
		sprite.play(&"chase_up" if offset.y < 0.0 else &"chase_down")
	move_and_slide()
	# Poll contact so sustained overlap still hurts after invulnerability expires.
	if contact_area.overlaps_body(target):
		target.take_damage()
