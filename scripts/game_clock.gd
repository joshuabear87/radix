extends Node

signal time_changed
signal day_changed

@export var real_minutes_per_day: float = 24.0

var day: int = 1
var hour: int = 22
var minute: int = 0

var paused: bool = false
var accumulated_time: float = 0.0


func _process(delta: float) -> void:
	if paused:
		return

	var seconds_per_minute = real_minutes_per_day * 60.0 / 1440.0

	accumulated_time += delta

	while accumulated_time >= seconds_per_minute:
		accumulated_time -= seconds_per_minute
		advance_minute()


func advance_minute() -> void:
	minute += 1

	if minute >= 60:
		minute = 0
		hour += 1

	if hour >= 24:
		hour = 0
		day += 1
		day_changed.emit()

	time_changed.emit()

func is_daytime() -> bool:
	return hour >= 6 and hour < 19


func sleep_until_morning() -> void:
	day += 1
	hour = 7
	minute = 0
	accumulated_time = 0.0

	day_changed.emit()
	time_changed.emit()


func get_time_string() -> String:
	return "%02d:%02d" % [hour, minute]
