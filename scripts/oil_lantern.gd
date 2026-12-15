extends Node2D

@export var lit_texture: Texture2D
@export var unlit_texture: Texture2D
@export var starts_lit: bool = false
@export var base_energy: float = 0.8
@export var flicker_amount: float = 0.08

@onready var sprite: Sprite2D = $Sprite2D
@onready var flame_light: PointLight2D = $FlameLight
@onready var interaction_area: Area2D = $InteractionArea

var is_lit: bool = false
var flicker_time: float = 0.0


func _ready() -> void:
	add_to_group("interactable")
	is_lit = starts_lit
	flicker_time = randf_range(0.0, 10.0)
	update_state()


func can_interact(player: Node2D) -> bool:
	return interaction_area.overlaps_body(player)


func interact() -> void:
	is_lit = not is_lit
	update_state()


func update_state() -> void:
	sprite.texture = lit_texture if is_lit else unlit_texture
	flame_light.enabled = is_lit
	flame_light.energy = base_energy


func _process(delta: float) -> void:
	if not is_lit:
		return

	flicker_time += delta

	var flicker = (
		sin(flicker_time * 7.0) +
		sin(flicker_time * 13.0) * 0.5
	)

	flame_light.energy = base_energy + flicker * flicker_amount
