extends Resource
class_name Inventory

@export var capacity: int = 24
@export var slots: Array[ItemStack] = []


func initialize() -> void:
	slots.resize(capacity)


func add_item(item: ItemData, quantity: int = 1) -> int:
	if item == null or quantity <= 0:
		return quantity

	# Fill existing stacks first.
	for stack in slots:
		if stack == null or stack.is_empty():
			continue

		if stack.item.id == item.id:
			var space = item.max_stack - stack.quantity
			var amount = mini(space, quantity)

			if amount > 0:
				stack.quantity += amount
				quantity -= amount

			if quantity == 0:
				changed.emit()
				return 0

	# Fill empty slots.
	for i in range(slots.size()):
		if slots[i] == null or slots[i].is_empty():
			var stack = ItemStack.new()
			stack.item = item
			stack.quantity = mini(quantity, item.max_stack)

			slots[i] = stack
			quantity -= stack.quantity

			if quantity == 0:
				changed.emit()
				return 0

	changed.emit()
	return quantity


func remove_item(slot_index: int, quantity: int = 1) -> int:
	if slot_index < 0 or slot_index >= slots.size():
		return 0

	if quantity <= 0:
		return 0

	var stack = slots[slot_index]

	if stack == null or stack.is_empty():
		return 0

	var removed = mini(quantity, stack.quantity)
	stack.quantity -= removed

	if stack.quantity <= 0:
		slots[slot_index] = null

	changed.emit()
	return removed
