extends Area2D

signal ignited

var is_lit: bool = false

@onready var fire: AnimatedSprite2D = $Fire


func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


func _on_body_entered(body: Node2D) -> void:
	if body is FlamePlayer:
		if not body.carrying_candle_changed.is_connected(_on_carrying_changed):
			body.carrying_candle_changed.connect(_on_carrying_changed)
		_try_ignite(body)


func _on_body_exited(body: Node2D) -> void:
	if body is FlamePlayer and body.carrying_candle_changed.is_connected(_on_carrying_changed):
		body.carrying_candle_changed.disconnect(_on_carrying_changed)


func _on_carrying_changed(is_carrying: bool) -> void:
	if is_carrying:
		for body in get_overlapping_bodies():
			if body is FlamePlayer:
				_try_ignite(body)


func _try_ignite(player: FlamePlayer) -> void:
	if not player.controls_enabled or is_lit or player.state != FlamePlayer.State.CARRYING_CANDLE:
		return
	# Mark first so the state-change signal cannot ignite this point twice.
	is_lit = true
	player.place_candle()
	fire.show()
	fire.play(&"burn")
	AudioManager.play_ritual()
	ignited.emit()


func reset_for_stage() -> void:
	is_lit = false
	fire.stop()
	fire.frame = 0
	fire.hide()
