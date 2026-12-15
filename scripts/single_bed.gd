
extends StaticBody2D

const SLEEP_MENU = preload("res://scenes/ui/sleep_menu.tscn")

@onready var interaction_area: Area2D = $InteractionArea

var menu_open: bool = false
var active_player: CharacterBody2D
var menu_layer: CanvasLayer


func _ready() -> void:
	add_to_group("interactable")


func can_interact(player: Node2D) -> bool:
	return not menu_open and interaction_area.overlaps_body(player)


func interact() -> void:
	if menu_open or SceneManager.transitioning:
		return

	active_player = get_tree().current_scene.find_child(
		"Player", true, false
	)

	if active_player == null:
		return

	menu_open = true

	active_player.velocity = Vector2.ZERO
	active_player.set_physics_process(false)
	active_player.set_process_unhandled_input(false)
	active_player.update_animation()

	menu_layer = CanvasLayer.new()
	menu_layer.layer = 50
	add_child(menu_layer)

	var menu = SLEEP_MENU.instantiate()
	menu_layer.add_child(menu)

	menu.sleep_confirmed.connect(_on_sleep_confirmed)
	menu.sleep_cancelled.connect(_close_menu)


func _on_sleep_confirmed() -> void:
	GameClock.paused = true

	await SceneManager.fade_to(1.0, 0.6)
	await get_tree().create_timer(0.8).timeout

	GameClock.sleep_until_morning()

	await SceneManager.fade_to(0.0, 0.6)

	GameClock.paused = false
	_close_menu()


func _close_menu() -> void:
	if is_instance_valid(menu_layer):
		menu_layer.queue_free()

	if is_instance_valid(active_player):
		active_player.set_physics_process(true)
		active_player.set_process_unhandled_input(true)

	menu_open = false
