extends Node

const CANDLE = preload("res://assets/audio/ambience/candle_loop.wav")
const MUSIC = preload("res://assets/audio/music/underworld_loop.wav")
const RITUAL = preload("res://assets/audio/sfx/ritual_ignite.wav")
const HIT = preload("res://assets/audio/sfx/player_hit.wav")
const FEAR = preload("res://assets/audio/sfx/wrath_fear.wav")
const CLICK = preload("res://assets/audio/ui/click.wav")

var candle: AudioStreamPlayer
var music: AudioStreamPlayer
var ritual: AudioStreamPlayer
var hit: AudioStreamPlayer
var fear: AudioStreamPlayer
var ui: AudioStreamPlayer
var fear_cooldown: float = 0.0


func _ready() -> void:
	music = _make_player("Music", MUSIC, -15.0, true)
	candle = _make_player("Candle", CANDLE, -15.0, true)
	ritual = _make_player("Ritual", RITUAL, -5.0)
	ritual.max_polyphony = 4
	hit = _make_player("Hit", HIT, -3.0)
	fear = _make_player("Fear", FEAR, -10.0)
	ui = _make_player("UI", CLICK, -8.0)
	ui.max_polyphony = 4
	music.play()


func _make_player(label: String, source: AudioStreamWAV, level: float, loop: bool = false) -> AudioStreamPlayer:
	var player := AudioStreamPlayer.new()
	player.name = label
	var stream := source.duplicate() as AudioStreamWAV
	if loop:
		stream.loop_mode = AudioStreamWAV.LOOP_FORWARD
		stream.loop_begin = 0
		stream.loop_end = roundi(stream.get_length() * stream.mix_rate)
	player.stream = stream
	player.volume_db = level
	add_child(player)
	return player


func _process(delta: float) -> void:
	fear_cooldown = maxf(0.0, fear_cooldown - delta)


func set_carrying_candle(enabled: bool) -> void:
	if enabled and not candle.playing:
		candle.play()
	elif not enabled:
		candle.stop()


func play_ritual() -> void:
	ritual.play()


func play_hit() -> void:
	hit.play()


func play_wrath_fear() -> void:
	# Share a cooldown so five enemies cannot flood the mix simultaneously.
	if fear_cooldown <= 0.0:
		fear.play()
		fear_cooldown = 1.2


func play_ui_click() -> void:
	ui.play()


func reset_gameplay_audio() -> void:
	candle.stop()
	fear.stop()
	ritual.stop()
	hit.stop()
	fear_cooldown = 0.0


func _exit_tree() -> void:
	for child in get_children():
		if child is AudioStreamPlayer:
			child.stop()
			child.stream = null
