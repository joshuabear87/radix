extends Node

var inventory: Inventory = Inventory.new()

const MANA_LEAF = preload("res://resources/items/mana_leaf.tres")


func _ready() -> void:
	inventory.capacity = 24
	inventory.initialize()

	# Temporary inventory test.
	var remaining = inventory.add_item(MANA_LEAF, 250)

	for stack in inventory.slots:
		if stack != null:
			print(stack.item.display_name, ": ", stack.quantity)

	print("Remaining items: ", remaining)
