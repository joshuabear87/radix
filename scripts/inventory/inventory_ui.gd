extends Control

const SLOT_SCENE = preload("res://scenes/ui/inventory_slot.tscn")

@onready var inventory_grid: GridContainer = $CenterContainer/PanelContainer/MarginContainer/VBoxContainer/InventoryGrid

@onready var capacity_label: Label = $CenterContainer/PanelContainer/MarginContainer/VBoxContainer/CapacityLabel

@onready var item_description: Label = $CenterContainer/PanelContainer/MarginContainer/VBoxContainer/ItemDescription

@onready var close_button: Button = $CenterContainer/PanelContainer/MarginContainer/VBoxContainer/Header/CloseButton

var inventory: Inventory


func _ready() -> void:
	theme = preload("res://scripts/radix_theme.gd").new()

	inventory = PlayerInventory.inventory
	inventory.changed.connect(refresh_inventory)

	close_button.pressed.connect(queue_free)

	refresh_inventory()


func refresh_inventory() -> void:
	for child in inventory_grid.get_children():
		inventory_grid.remove_child(child)
		child.queue_free()

	var occupied_slots: int = 0

	for i in range(inventory.slots.size()):
		var slot = SLOT_SCENE.instantiate()
		inventory_grid.add_child(slot)

		var stack = inventory.slots[i]

		slot.set_stack(stack)
		slot.pressed.connect(select_item.bind(i))

		if stack != null and not stack.is_empty():
			occupied_slots += 1

	capacity_label.text = "%d / %d slots" % [
		occupied_slots, inventory.capacity
	]


func select_item(index: int) -> void:
	var stack = inventory.slots[index]

	if stack == null or stack.is_empty():
		item_description.text = "Empty slot."
		return

	item_description.text = "%s\nQuantity: %d\n\n%s" % [
		stack.item.display_name,
		stack.quantity,
		stack.item.description
	]
