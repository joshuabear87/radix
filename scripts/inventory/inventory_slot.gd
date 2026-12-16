extends Button

@onready var item_icon: TextureRect = $ItemIcon
@onready var quantity_label: Label = $QuantityLabel

var item_stack: ItemStack


func set_stack(stack: ItemStack) -> void:
	item_stack = stack

	if stack == null or stack.is_empty():
		item_icon.texture = null
		quantity_label.text = ""
		tooltip_text = ""
		return

	item_icon.texture = stack.item.icon
	quantity_label.text = str(stack.quantity)
	tooltip_text = stack.item.display_name
