class_name FlamePlayer
extends CharacterBody2D

signal carrying_candle_changed(is_carrying: bool)
signal health_changed(value: int)
signal died

enum State { DEFAULT, CARRYING_CANDLE }

const DIRECTIONS = ["move_down", "move_up", "move_left", "move_right"]

@export_range(0.0, 1000.0, 1.0) var move_speed: float = 52.0

@onready var walking_sprite: AnimatedSprite2D = $WalkingSprite
@onready var candle_walking_sprite: AnimatedSprite2D = $CandleWalkingSprite

var facing_action: String = "move_down"
var pressed_directions: Array[String] = []
var state: State = State.DEFAULT
var is_walking: bool = false
var controls_enabled: bool = true
const MAX_HEALTH: int = 3
const DAMAGE_COOLDOWN: float = 1.2
var health: int = MAX_HEALTH
var damage_cooldown: float = 0.0


func _ready() -> void:
	_update_sprite()


func pick_up_candle() -> bool:
	if not controls_enabled or state == State.CARRYING_CANDLE:
		return false
	state = State.CARRYING_CANDLE
	AudioManager.set_carrying_candle(true)
	_update_sprite()
	carrying_candle_changed.emit(true)
	return true


func place_candle() -> bool:
	if state != State.CARRYING_CANDLE:
		return false
	state = State.DEFAULT
	AudioManager.set_carrying_candle(false)
	_update_sprite()
	carrying_candle_changed.emit(false)
	return true


func _update_sprite() -> void:
	walking_sprite.visible = state == State.DEFAULT
	candle_walking_sprite.visible = state == State.CARRYING_CANDLE
	for animated_sprite in [walking_sprite, candle_walking_sprite]:
		if animated_sprite.visible:
			animated_sprite.animation = facing_action
			if is_walking:
				animated_sprite.play()
			else:
				animated_sprite.stop()
				animated_sprite.frame = 0
		else:
			animated_sprite.stop()


func set_controls_enabled(enabled: bool) -> void:
	controls_enabled = enabled
	AudioManager.set_carrying_candle(enabled and state == State.CARRYING_CANDLE)
	set_physics_process(enabled)
	set_process_input(enabled)
	pressed_directions.clear()
	velocity = Vector2.ZERO
	is_walking = false
	_update_sprite()


func reset_for_stage(spawn_position: Vector2) -> void:
	AudioManager.set_carrying_candle(false)
	health = MAX_HEALTH
	damage_cooldown = 0.0
	modulate = Color.WHITE
	health_changed.emit(health)
	global_position = spawn_position
	state = State.DEFAULT
	facing_action = "move_down"
	is_walking = false
	_update_sprite()


func _input(event: InputEvent) -> void:
	for action in DIRECTIONS:
		if event.is_action_pressed(action):
			pressed_directions.erase(action)
			pressed_directions.append(action)
		elif event.is_action_released(action):
			pressed_directions.erase(action)


func take_damage() -> void:
	if not controls_enabled or health <= 0 or damage_cooldown > 0.0:
		return
	health -= 1
	AudioManager.play_hit()
	damage_cooldown = DAMAGE_COOLDOWN
	modulate = Color(1.0, 0.45, 0.45)
	health_changed.emit(health)
	if health == 0:
		set_controls_enabled(false)
		died.emit()


func _physics_process(delta: float) -> void:
	damage_cooldown = maxf(0.0, damage_cooldown - delta)
	if damage_cooldown <= DAMAGE_COOLDOWN - 0.2:
		modulate = Color.WHITE
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if direction != Vector2.ZERO:
		_update_facing(direction)
	velocity = direction * move_speed
	move_and_slide()
	is_walking = get_position_delta().length_squared() > 0.000001
	_update_sprite()


func _update_facing(direction: Vector2) -> void:
	# Use the most recently pressed direction that contributes to movement.
	# Opposing keys cancel each other and should not change the facing.
	for index in range(pressed_directions.size() - 1, -1, -1):
		var action := pressed_directions[index]
		if (action == "move_left" and direction.x < 0.0
			or action == "move_right" and direction.x > 0.0
			or action == "move_up" and direction.y < 0.0
			or action == "move_down" and direction.y > 0.0):
			facing_action = action
			return
