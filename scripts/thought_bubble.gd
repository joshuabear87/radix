extends Node2D

@onready var panel: PanelContainer = $PanelContainer
@onready var thought_text: Label = $PanelContainer/MarginContainer/ThoughtText
@onready var timer: Timer = $Timer

var starting_position: Vector2
var dismiss_distance: float = 32.0
var is_dismissing: bool = false


func _ready() -> void:
	z_index = 100

	var style = StyleBoxFlat.new()
	style.bg_color = Color("#f4ecd9")
	style.border_color = Color("#84745c")
	style.set_border_width_all(1)
	style.set_corner_radius_all(8)

	panel.add_theme_stylebox_override("panel", style)
	thought_text.add_theme_color_override("font_color", Color("#493e30"))

	starting_position = get_parent().global_position
	timer.timeout.connect(dismiss)


func _process(_delta: float) -> void:
	if is_dismissing:
		return

	var distance = get_parent().global_position.distance_to(starting_position)

	if distance >= dismiss_distance:
		dismiss()


func show_thought(message: String) -> void:
	thought_text.text = message

	await get_tree().process_frame

	panel.position = Vector2(
		-panel.size.x / 2,
		-panel.size.y
	)

	timer.start()


func dismiss() -> void:
	if is_dismissing:
		return

	is_dismissing = true
	timer.stop()

	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 0.25)

	await tween.finished
	queue_free()
