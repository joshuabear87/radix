extends CanvasModulate

@export var day_color: Color = Color("#B5B0A8")
@export var night_color: Color = Color("#454D68")
@export var sunrise_color: Color = Color("#B5A08B")
@export var sunset_color: Color = Color("#B58D75")


func _ready() -> void:
	GameClock.time_changed.connect(update_lighting)
	update_lighting()


func update_lighting() -> void:
	var time = GameClock.hour + GameClock.minute / 60.0

	if time < 5.0:
		color = night_color

	elif time < 7.0:
		color = night_color.lerp(
			sunrise_color, (time - 5.0) / 2.0
		)

	elif time < 9.0:
		color = sunrise_color.lerp(
			day_color, (time - 7.0) / 2.0
		)

	elif time < 17.0:
		color = day_color

	elif time < 19.0:
		color = day_color.lerp(
			sunset_color, (time - 17.0) / 2.0
		)

	elif time < 21.0:
		color = sunset_color.lerp(
			night_color, (time - 19.0) / 2.0
		)

	else:
		color = night_color
