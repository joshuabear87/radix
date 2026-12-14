
extends Theme

# RADIX COLOR PALETTE

const BACKGROUND = Color("#182129")
const SURFACE = Color("#25323D")
const BUTTON = Color("#354653")
const GOLD = Color("#DFC99D")
const BORDER = Color("#756343")
const TEXT = Color("#E5DFD3")
const MUTED = Color("#A89E89")
const HOVER = Color("#46596A")
const PRESSED = Color("#1D2933")


func _init() -> void:

	# Default typography
	default_font_size = 16

	set_color("font_color", "Label", TEXT)

	# Standard buttons
	style_button("Button")
	style_button("OptionButton")
	style_button("ColorPickerButton")

	# Text input fields
	set_stylebox("normal", "LineEdit",
		make_style(SURFACE, BORDER))
	set_stylebox("focus", "LineEdit",
		make_style(SURFACE, GOLD))

	set_color("font_color", "LineEdit", TEXT)
	set_color("font_placeholder_color", "LineEdit", MUTED)
	set_color("caret_color", "LineEdit", GOLD)
	set_color("selection_color", "LineEdit", HOVER)

	# Dropdown menus
	set_stylebox("panel", "PopupMenu",
		make_style(BACKGROUND, BORDER))
	set_stylebox("hover", "PopupMenu",
		make_style(HOVER, GOLD))

	set_color("font_color", "PopupMenu", TEXT)
	set_color("font_hover_color", "PopupMenu", GOLD)
	set_constant("v_separation", "PopupMenu", 10)

	# General panels
	set_stylebox("panel", "Panel",
		make_style(BACKGROUND, BORDER))
	set_stylebox("panel", "PanelContainer",
		make_style(BACKGROUND, BORDER))


func style_button(type: String) -> void:

	set_stylebox("normal", type,
		make_style(BUTTON, BORDER))

	set_stylebox("hover", type,
		make_style(HOVER, GOLD))

	set_stylebox("pressed", type,
		make_style(PRESSED, GOLD))

	set_stylebox("focus", type,
		make_style(Color.TRANSPARENT, GOLD))

	set_stylebox("disabled", type,
		make_style(BACKGROUND, Color("#41474B")))

	set_color("font_color", type, TEXT)
	set_color("font_hover_color", type, GOLD)
	set_color("font_pressed_color", type, GOLD)
	set_color("font_focus_color", type, GOLD)
	set_color("font_disabled_color", type, MUTED)


func make_style(
	bg_color: Color,
	border_color: Color
) -> StyleBoxFlat:

	var style = StyleBoxFlat.new()

	style.bg_color = bg_color
	style.border_color = border_color

	style.set_border_width_all(1)
	style.set_corner_radius_all(4)

	style.content_margin_left = 12
	style.content_margin_right = 12
	style.content_margin_top = 6
	style.content_margin_bottom = 6

	return style
