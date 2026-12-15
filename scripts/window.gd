extends Node2D

@export var day_texture: Texture2D
@export var night_texture: Texture2D
@export var maximum_light_energy: float = 0.5

@onready var outdoor_view: Sprite2D = $OutdoorView
@onready var sunlight: PointLight2D = $Sunlight


func _ready() -> void:
	GameClock.time_changed.connect(update_lighting)
	update_lighting()


func update_lighting() -> void:
	var time = GameClock.hour + GameClock.minute / 60.0
	var daylight: float = 0.0

	if time >= 6.0 and time < 8.0:
		daylight = (time - 6.0) / 2.0
	elif time >= 8.0 and time < 17.0:
		daylight = 1.0
	elif time >= 17.0 and time < 19.0:
		daylight = (19.0 - time) / 2.0

	sunlight.enabled = true

	if GameClock.is_daytime():
		sunlight.color = Color("#FFF0D2")
		sunlight.energy = daylight * maximum_light_energy
	else:
		sunlight.color = Color("#9AB8EE")
		sunlight.energy = 0.35


	if GameClock.is_daytime():
		outdoor_view.texture = day_texture
	else:
		outdoor_view.texture = night_texture
