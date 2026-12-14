
extends Control

signal sleep_confirmed
signal sleep_cancelled

@onready var sleep_button: Button = $CenterContainer/PanelContainer/VBoxContainer/SleepButton
@onready var cancel_button: Button = $CenterContainer/PanelContainer/VBoxContainer/CancelButton

func _ready() -> void:
	theme = preload("res://scripts/radix_theme.gd").new()

	sleep_button.pressed.connect(_on_sleep_pressed)
	cancel_button.pressed.connect(_on_cancel_pressed)

	sleep_button.grab_focus()


func _on_sleep_pressed() -> void:
	sleep_confirmed.emit()
	queue_free()


func _on_cancel_pressed() -> void:
	sleep_cancelled.emit()
	queue_free()
