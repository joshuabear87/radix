extends StaticBody2D

@export_multiline var thought_message: String = ""

@onready var interaction_area: Area2D = $InteractionArea


func _ready() -> void:
	add_to_group("interactable")


func can_interact(player: Node2D) -> bool:
	return interaction_area.overlaps_body(player)


func interact() -> void:
	var player = get_tree().current_scene.find_child(
		"Player", true, false
	)

	if player != null:
		player.show_thought(thought_message)
