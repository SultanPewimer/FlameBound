extends Node2D

enum Phase { MENU, TRANSITION, PLAYING, COMPLETED, GAME_OVER }

const WRATH_SCENE = preload("res://scenes/enemies/wrath.tscn")
const ENEMY_SPAWNS = [
	Vector2(350, 350), Vector2(1170, 350), Vector2(1050, 700),
	Vector2(450, 700), Vector2(768, 280),
]

var phase: Phase = Phase.MENU
var stage_number: int = 1
var spawn_position: Vector2

@onready var enemies: Node2D = $Enemies
@onready var hud: CanvasLayer = $HUD
@onready var health_label: Label = $HUD/HealthLabel
@onready var ritual_points: Node2D = $RitualPoints
@onready var player: FlamePlayer = $Player
@onready var player_camera: Camera2D = $Player/Camera2D
@onready var menu_camera: Camera2D = $MenuCamera
@onready var overlay: Control = $CompletionScreen/Overlay
@onready var darkness: ColorRect = $CompletionScreen/Overlay/Darkness
@onready var completion_text: Label = $CompletionScreen/Overlay/CompletionText
@onready var start_button: Button = $CompletionScreen/Overlay/StartButton
@onready var tutorial_button: Button = $CompletionScreen/Overlay/TutorialButton
@onready var tutorial_panel: PanelContainer = $CompletionScreen/Overlay/TutorialPanel
@onready var tutorial_back: Button = $CompletionScreen/Overlay/TutorialPanel/Margin/Content/BackButton


func _ready() -> void:
	spawn_position = player.global_position
	player.health_changed.connect(_update_health)
	player.died.connect(_on_player_died)
	hud.hide()
	for point in ritual_points.get_children():
		point.ignited.connect(_on_ritual_point_ignited)
	player.set_controls_enabled(false)
	player_camera.enabled = false
	menu_camera.make_current()
	overlay.show()
	darkness.color.a = 0.75
	completion_text.hide()
	start_button.show()
	tutorial_button.pressed.connect(_show_tutorial)
	tutorial_back.pressed.connect(_hide_tutorial)
	start_button.pressed.connect(_start_game)
	# Connect once; Retry reuses the Start button and receives the same click.
	for button in [start_button, tutorial_button, tutorial_back]:
		button.pressed.connect(AudioManager.play_ui_click)
	start_button.grab_focus()


func _start_game() -> void:
	if phase != Phase.MENU and phase != Phase.GAME_OVER:
		return
	phase = Phase.TRANSITION
	tutorial_button.hide()
	tutorial_panel.hide()
	start_button.hide()
	await _begin_stage()


func _begin_stage() -> void:
	AudioManager.reset_gameplay_audio()
	for enemy in enemies.get_children():
		enemies.remove_child(enemy)
		enemy.queue_free()
	for point in ritual_points.get_children():
		point.reset_for_stage()
	player.reset_for_stage(spawn_position)
	var enemy_count := clampi(stage_number - 1, 0, ENEMY_SPAWNS.size())
	for index in range(enemy_count):
		var enemy = WRATH_SCENE.instantiate()
		enemies.add_child(enemy)
		enemy.global_position = ENEMY_SPAWNS[index]
		enemy.target = player
		enemy.chase_speed *= pow(1.05, maxi(stage_number - 6, 0))
	hud.show()
	menu_camera.enabled = false
	player_camera.enabled = true
	player_camera.make_current()
	player_camera.reset_smoothing()
	completion_text.hide()
	var tween := create_tween()
	tween.tween_property(darkness, "color:a", 0.0, 0.8)
	await tween.finished
	overlay.hide()
	phase = Phase.PLAYING
	player.set_controls_enabled(true)
	_set_enemies_active(true)


func _on_ritual_point_ignited() -> void:
	if phase != Phase.PLAYING:
		return
	for point in ritual_points.get_children():
		if not point.is_lit:
			return
	phase = Phase.COMPLETED
	_set_enemies_active(false)
	player.set_controls_enabled(false)
	completion_text.text = "stage %d completed" % stage_number
	completion_text.modulate.a = 0.0
	completion_text.show()
	overlay.show()
	var tween := create_tween()
	tween.tween_property(darkness, "color:a", 0.95, 1.2)
	tween.tween_property(completion_text, "modulate:a", 1.0, 0.5)
	tween.tween_interval(1.5)
	await tween.finished
	stage_number += 1
	phase = Phase.TRANSITION
	await _begin_stage()


func _set_enemies_active(enabled: bool) -> void:
	for enemy in enemies.get_children():
		enemy.set_active(enabled)


func _update_health(value: int) -> void:
	health_label.text = "Health = %d" % value


func _on_player_died() -> void:
	if phase != Phase.PLAYING:
		return
	phase = Phase.GAME_OVER
	_set_enemies_active(false)
	completion_text.text = "Game Over"
	completion_text.modulate.a = 0.0
	completion_text.show()
	overlay.show()
	var tween := create_tween()
	tween.tween_property(darkness, "color:a", 0.95, 0.8)
	tween.tween_property(completion_text, "modulate:a", 1.0, 0.4)
	await tween.finished
	start_button.text = "Retry"
	start_button.offset_top = 90.0
	start_button.offset_bottom = 180.0
	start_button.show()
	start_button.grab_focus()


func _show_tutorial() -> void:
	if phase != Phase.MENU:
		return
	start_button.hide()
	tutorial_button.hide()
	tutorial_panel.show()
	tutorial_back.grab_focus()


func _hide_tutorial() -> void:
	tutorial_panel.hide()
	if phase == Phase.MENU:
		start_button.show()
		tutorial_button.show()
		tutorial_button.grab_focus()


func _unhandled_input(event: InputEvent) -> void:
	if phase == Phase.MENU and tutorial_panel.visible and event.is_action_pressed("ui_cancel"):
		_hide_tutorial()
		get_viewport().set_input_as_handled()
