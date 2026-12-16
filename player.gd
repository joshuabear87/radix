
extends CharacterBody2D

@onready var body: AnimatedSprite2D = $Appearance/Body

const WALK_SHEET = preload("res://assets/characters/sprites/masculine/walk.png")
const IDLE_SPRITE = preload("res://assets/characters/sprites/masculine/idle.png")

var animation_direction: String = "down"

const THOUGHT_BUBBLE = preload("res://scenes/ui/thought_bubble.tscn")

var active_thought: Node2D

const INVENTORY_UI = preload("res://scenes/ui/inventory_ui.tscn")

var inventory_layer: CanvasLayer
var inventory_menu: Control
var inventory_open: bool = false

# ==========================================
# MOVEMENT SETTINGS
# ==========================================

@export var walk_speed: float = 120.0
@export var sprint_speed: float = 200.0
@export var dodge_speed: float = 400.0
@export var dodge_duration: float = 0.15
@export var dodge_cooldown: float = 0.8

# ==========================================
# PLAYER STATE
# ==========================================

var facing_direction: Vector2 = Vector2.DOWN
var dodge_direction: Vector2 = Vector2.ZERO
var dodge_timer: float = 0.0
var cooldown_timer: float = 0.0

# ==========================================
# MAIN GAME LOOP
# ==========================================

func _physics_process(delta: float) -> void:
	cooldown_timer = maxf(cooldown_timer - delta, 0.0)

	if dodge_timer > 0.0:
		dodge_timer -= delta
		velocity = dodge_direction * dodge_speed
		move_and_slide()
		return

	handle_movement()

	if Input.is_action_just_pressed("dodge") and cooldown_timer <= 0.0:
		dodge()
		move_and_slide()
		return
	
	handle_combat()
	handle_interaction()
	handle_abilities()

	move_and_slide()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("inventory"):
		toggle_inventory()
		get_viewport().set_input_as_handled()
		return

	if inventory_open:
		if event.is_action_pressed("ui_cancel"):
			close_inventory()

		get_viewport().set_input_as_handled()
		return
	
	if event.is_action_pressed("inventory"):
		open_inventory()

	elif event.is_action_pressed("character_stats"):
		open_character_stats()

	elif event.is_action_pressed("journal"):
		open_journal()

	elif event.is_action_pressed("world_map"):
		open_world_map()

	elif event.is_action_pressed("quick_menu"):
		open_quick_menu()

	elif event.is_action_pressed("cultivation"):
		open_cultivation()

	elif event.is_action_pressed("beast_menu"):
		open_beast_menu()

	elif event.is_action_pressed("pause"):
		open_pause_menu()

# ==========================================
# MOVEMENT
# ==========================================

func handle_movement() -> void:
	var direction = Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)

	if direction != Vector2.ZERO:
		facing_direction = direction

	var current_speed = walk_speed

	if Input.is_action_pressed("sprint"):
		current_speed = sprint_speed

	velocity = direction * current_speed


func dodge() -> void:
	if cooldown_timer > 0.0:
		return

	dodge_direction = facing_direction
	dodge_timer = dodge_duration
	cooldown_timer = dodge_cooldown
	velocity = dodge_direction * dodge_speed

# ==========================================
# COMBAT
# ==========================================

func handle_combat() -> void:
	if Input.is_action_just_pressed("attack"):
		attack()

	if Input.is_action_just_pressed("secondary_attack"):
		secondary_attack()


func attack() -> void:
	print("Primary attack")


func secondary_attack() -> void:
	print("Secondary attack")

# ==========================================
# INTERACTION AND ITEMS
# ==========================================

func handle_interaction() -> void:
	if Input.is_action_just_pressed("interact"):
		interact()

	if Input.is_action_just_pressed("use_consumable"):
		use_consumable()


func interact() -> void:
	for object in get_tree().get_nodes_in_group("interactable"):
		if object.can_interact(self):
			object.interact()
			return


func use_consumable() -> void:
	print("Use consumable")

# ==========================================
# BEASTS AND ABILITIES
# ==========================================

func handle_abilities() -> void:
	if Input.is_action_just_pressed("beast_ability"):
		beast_ability()

	if Input.is_action_just_pressed("manifestation"):
		manifest_beast()

	if Input.is_action_just_pressed("ability_1"):
		use_ability(1)

	if Input.is_action_just_pressed("ability_2"):
		use_ability(2)

	if Input.is_action_just_pressed("ability_3"):
		use_ability(3)

	if Input.is_action_just_pressed("ability_4"):
		use_ability(4)


func beast_ability() -> void:
	print("Beast ability")


func manifest_beast() -> void:
	print("Beast manifestation")


func use_ability(slot: int) -> void:
	print("Ability slot: ", slot)

# ==========================================
# GAME MENUS
# ==========================================

func toggle_inventory() -> void:
	if inventory_open:
		close_inventory()
	else:
		open_inventory()


func open_inventory() -> void:
	if inventory_open or SceneManager.transitioning:
		return

	inventory_open = true

	velocity = Vector2.ZERO
	set_physics_process(false)
	update_animation()

	inventory_layer = CanvasLayer.new()
	inventory_layer.layer = 50
	add_child(inventory_layer)

	inventory_menu = INVENTORY_UI.instantiate()
	inventory_layer.add_child(inventory_menu)

	inventory_menu.tree_exited.connect(_on_inventory_closed)


func close_inventory() -> void:
	if is_instance_valid(inventory_menu):
		inventory_menu.queue_free()


func _on_inventory_closed() -> void:
	if is_instance_valid(inventory_layer):
		inventory_layer.queue_free()

	inventory_open = false
	set_physics_process(true)


func open_character_stats() -> void:
	print("Open character statistics")


func open_journal() -> void:
	print("Open knowledge journal")


func open_world_map() -> void:
	print("Open world map")


func open_quick_menu() -> void:
	print("Open quick menu")


func open_cultivation() -> void:
	print("Open cultivation menu")


func open_beast_menu() -> void:
	print("Open beast menu")


func open_pause_menu() -> void:
	print("Open pause menu")
	
	
func _ready() -> void:
	setup_animations()



func setup_animations() -> void:
	var frames = SpriteFrames.new()
	var directions = ["down", "up", "left", "right"]

	for row in range(4):
		var direction = directions[row]
		var idle_name = "idle_" + direction
		var walk_name = "walk_" + direction

		# Standing animations
		frames.add_animation(idle_name)

		if direction == "down":
			frames.add_frame(idle_name, IDLE_SPRITE)
		else:
			frames.add_frame(idle_name, get_sprite_frame(0, row))

		# Walking animations
		frames.add_animation(walk_name)
		frames.set_animation_speed(walk_name, 8.0)
		frames.set_animation_loop(walk_name, true)

		for column in range(4):
			frames.add_frame(
				walk_name,
				get_sprite_frame(column, row)
			)

	body.sprite_frames = frames
	body.play("idle_down")

func get_sprite_frame(column: int, row: int) -> AtlasTexture:
	var frame = AtlasTexture.new()
	frame.atlas = WALK_SHEET
	frame.region = Rect2(column * 64, row * 96, 64, 96)
	return frame


func _process(_delta: float) -> void:
	update_animation()


func update_animation() -> void:
	if abs(facing_direction.x) > abs(facing_direction.y):
		if facing_direction.x > 0:
			animation_direction = "right"
		else:
			animation_direction = "left"
	else:
		if facing_direction.y > 0:
			animation_direction = "down"
		else:
			animation_direction = "up"

	var animation_name: String

	if velocity.length() > 0.1:
		animation_name = "walk_" + animation_direction
	else:
		animation_name = "idle_" + animation_direction

	if body.animation != animation_name:
		body.play(animation_name)

	if dodge_timer > 0.0:
		body.speed_scale = 2.0
	elif Input.is_action_pressed("sprint"):
		body.speed_scale = 1.5
	else:
		body.speed_scale = 1.0

func show_thought(message: String) -> void:
	if is_instance_valid(active_thought):
		active_thought.queue_free()

	active_thought = THOUGHT_BUBBLE.instantiate()
	add_child(active_thought)
	active_thought.scale = Vector2(0.55, 0.55)
	active_thought.position = Vector2(0, -36)
	active_thought.show_thought(message)
