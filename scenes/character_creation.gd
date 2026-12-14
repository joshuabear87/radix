
extends Control

const RadixTheme = preload("res://scripts/radix_theme.gd")
const MASCULINE_PORTRAIT = "res://assets/characters/portraits/body/masculine_01.png"
const FEMININE_PORTRAIT = "res://assets/characters/portraits/body/feminine_01.png"

@onready var body_portrait: TextureRect = $MainLayout/CharacterPreview/Portrait/Body
# CHARACTER CREATION CONTROLS

@onready var name_input: LineEdit = $MainLayout/CustomizationOptions/NameInput
@onready var body_select: OptionButton = $MainLayout/CustomizationOptions/BodySelect
@onready var hair_select: OptionButton = $MainLayout/CustomizationOptions/HairSelect

@onready var skin_color: ColorPickerButton = $MainLayout/CustomizationOptions/SkinColor
@onready var hair_color: ColorPickerButton = $MainLayout/CustomizationOptions/HairColor
@onready var eye_color: ColorPickerButton = $MainLayout/CustomizationOptions/EyeColor

@onready var begin_journey: Button = $MainLayout/CustomizationOptions/BeginJourney
@onready var character_status: Label = $MainLayout/CharacterPreview/CharacterStatus

# CHARACTER DATA

var character_data: Dictionary = {}


func _ready() -> void:
	theme = RadixTheme.new()

	setup_options()
	setup_colors()
	connect_signals()
	update_character()


# POPULATE DROPDOWNS

func setup_options() -> void:
	body_select.clear()
	body_select.add_item("Masculine")
	body_select.add_item("Feminine")
	body_select.select(0)

	hair_select.clear()
	hair_select.add_item("Tousled")
	hair_select.add_item("Short")
	hair_select.add_item("Long")
	hair_select.add_item("Wavy")
	hair_select.add_item("Tied back")
	hair_select.add_item("Braided")
	hair_select.select(0)


# DEFAULT APPEARANCE

func setup_colors() -> void:
	skin_color.color = Color("#DEB293")
	hair_color.color = Color("#71452F")
	eye_color.color = Color("#648568")

	skin_color.edit_alpha = false
	hair_color.edit_alpha = false
	eye_color.edit_alpha = false


# CONNECT INTERFACE EVENTS

func connect_signals() -> void:
	name_input.text_changed.connect(
		func(_value): update_character()
	)

	body_select.item_selected.connect(
		func(_index): update_character()
	)

	hair_select.item_selected.connect(
		func(_index): update_character()
	)

	skin_color.color_changed.connect(
		func(_color): update_character()
	)

	hair_color.color_changed.connect(
		func(_color): update_character()
	)

	eye_color.color_changed.connect(
		func(_color): update_character()
	)

	begin_journey.pressed.connect(begin_awakening)


# UPDATE CHARACTER DATA

func update_character() -> void:
	update_portrait()
	var character_name = name_input.text.strip_edges()

	character_data = {
		"name": character_name,
		"body_type": body_select.get_item_text(
			body_select.selected
		),
		"hairstyle": hair_select.get_item_text(
			hair_select.selected
		),
		"skin_color": skin_color.color.to_html(false),
		"hair_color": hair_color.color.to_html(false),
		"eye_color": eye_color.color.to_html(false),
		"rank": "Unawakened"
	}

	begin_journey.disabled = character_name.is_empty()

	if character_name.is_empty():
		character_status.text = "Unawakened"
	else:
		character_status.text = character_name + "\nUnawakened"


# BEGIN GAME

func begin_awakening() -> void:
	update_character()

	print("Character created:")
	print(JSON.stringify(character_data, "\t"))

func update_portrait() -> void:
	var portrait_path: String

	if body_select.selected == 0:
		portrait_path = MASCULINE_PORTRAIT
	else:
		portrait_path = FEMININE_PORTRAIT

	if ResourceLoader.exists(portrait_path):
		body_portrait.texture = load(portrait_path)
