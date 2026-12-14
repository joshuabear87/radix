
extends Node

# ==========================================
# TRANSITION SETTINGS
# ==========================================

var transitioning: bool = false
var saved_direction: Vector2 = Vector2.DOWN

var fade_out_duration: float = 0.20
var fade_in_duration: float = 0.25

var transition_layer: CanvasLayer
var fade_rect: ColorRect

# ==========================================
# INITIALIZATION
# ==========================================

func _ready() -> void:
	transition_layer = CanvasLayer.new()
	transition_layer.layer = 100
	add_child(transition_layer)

	fade_rect = ColorRect.new()
	transition_layer.add_child(fade_rect)

	fade_rect.set_anchors_and_offsets_preset(
		Control.PRESET_FULL_RECT
	)

	fade_rect.color = Color(0, 0, 0, 0)
	fade_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE

# ==========================================
# SCENE TRANSITION
# ==========================================

func transition_to(scene_path: String, spawn_name: String) -> void:
	if transitioning:
		return

	transitioning = true

	var player = get_tree().current_scene.find_child("Player", true, false)

	if player != null:
		saved_direction = player.facing_direction
		player.velocity = Vector2.ZERO
		player.set_physics_process(false)
		player.set_process_unhandled_input(false)
		player.update_animation()

	call_deferred("_change_scene", scene_path, spawn_name)


func _change_scene(scene_path: String, spawn_name: String) -> void:

	# Fade to black
	await fade_to(1.0, fade_out_duration)

	# Change scene
	var error = get_tree().change_scene_to_file(scene_path)

	if error != OK:
		await fade_to(0.0, fade_in_duration)

		var old_player = get_tree().current_scene.find_child("Player", true, false)

		if old_player != null:
			old_player.set_physics_process(true)
			old_player.set_process_unhandled_input(true)

		transitioning = false
		return

	await get_tree().scene_changed

	var scene = get_tree().current_scene
	var player = scene.find_child("Player", true, false)
	var spawn = scene.get_node_or_null(spawn_name)

	# Position the player
	if player != null:
		player.set_physics_process(false)
		player.set_process_unhandled_input(false)
		player.velocity = Vector2.ZERO

		if spawn != null:
			player.global_position = spawn.global_position

		player.facing_direction = saved_direction
		player.update_animation()

		# Reset camera position
		var camera = player.get_node_or_null("Camera2D")

		if camera != null:
			camera.reset_smoothing()
			camera.force_update_scroll()

	# Reveal the new scene
	await fade_to(0.0, fade_in_duration)

	# Restore player movement
	if player != null:
		player.set_physics_process(true)
		player.set_process_unhandled_input(true)

	transitioning = false

# ==========================================
# FADE ANIMATION
# ==========================================

func fade_to(alpha: float, duration: float) -> void:
	var tween = create_tween()

	tween.tween_property(
		fade_rect,
		"color:a",
		alpha,
		duration
	).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

	await tween.finished
