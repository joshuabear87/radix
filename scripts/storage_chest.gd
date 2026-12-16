extends StaticBody2D

@export var closed_texture: Texture2D
@export var open_texture: Texture2D

@onready var sprite: Sprite2D = $Sprite2D
@onready var interaction_area: Area2D = $InteractionArea

var is_open: bool = false


func _ready() -> void:
	add_to_group("interactable")
	update_visual()


func can_interact(player: Node2D) -> bool:
	return interaction_area.overlaps_body(player)


func interact() -> void:
	is_open = not is_open
	update_visual()


func update_visual() -> void:
	sprite.texture = open_texture if is_open else closed_texture
