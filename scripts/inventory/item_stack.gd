extends Resource
class_name ItemStack

@export var item: ItemData
@export var quantity: int = 1


func is_empty() -> bool:
	return item == null or quantity <= 0
