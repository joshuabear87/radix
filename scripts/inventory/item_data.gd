extends Resource
class_name ItemData

enum Category {
	MATERIAL,
	FOOD,
	CONSUMABLE,
	EQUIPMENT,
	CULTIVATION,
	BEAST,
	QUEST,
	MISCELLANEOUS
}

enum Rarity {
	COMMON,
	UNCOMMON,
	RARE,
	EPIC,
	LEGENDARY,
	MYTHIC
}

@export var id: StringName
@export var display_name: String
@export_multiline var description: String
@export var icon: Texture2D

@export var category: Category = Category.MATERIAL
@export var rarity: Rarity = Rarity.COMMON

@export_range(1, 999) var max_stack: int = 99
@export var sell_value: int = 0
