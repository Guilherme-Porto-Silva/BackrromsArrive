extends CharacterBody2D

class_name Player

const SPEED = 300

const full_hp: int = 100

const KIAN_TEXTURE = "res://Objects/ObjectImages/kian.png"

const MODIAL_TEXTURE = "res://Objects/ObjectImages/mondial.png"

const POWDER_TEXTURE = "res://Objects/ObjectImages/powder.png"

const FILTER_TEXTURE = "res://Objects/ObjectImages/filter.png"

var animated_sprite: AnimatedSprite2D

var hp_bar: ColorRect

var player_sprite: Sprite2D

var direction: String

var incapacitated: bool

var kian_container: ColorRect

var modial_container: ColorRect

var powder_container: ColorRect

var filter_container: ColorRect

var kian_sprite: TextureRect

var modial_sprite: TextureRect

var powder_sprite: TextureRect

var filter_sprite: TextureRect



func setup_item_sprites() -> void:

	kian_sprite = create_item_sprite(kian_container, KIAN_TEXTURE)

	kian_sprite.z_index = 10

	modial_sprite = create_item_sprite(modial_container, MODIAL_TEXTURE)

	modial_sprite.z_index = 10

	powder_sprite = create_item_sprite(powder_container, POWDER_TEXTURE)

	powder_sprite.z_index = 10

	filter_sprite = create_item_sprite(filter_container, FILTER_TEXTURE)

	filter_sprite.z_index = 10



func create_item_sprite(container: ColorRect, texture_path: String) -> TextureRect:
	
	var texture_rect = TextureRect.new()
	
	texture_rect.texture = load(texture_path)
	
	texture_rect.visible = false
	
	texture_rect.expand_mode = TextureRect.EXPAND_FIT_WIDTH_PROPORTIONAL
	
	texture_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	
	texture_rect.position = Vector2.ZERO
	
	texture_rect.size = container.size
	
	container.add_child(texture_rect)
	
	return texture_rect



func manege_items() -> void:
	
	kian_sprite.visible = Memory.kian_found
	
	modial_sprite.visible = Memory.mondial_found
	
	powder_sprite.visible = Memory.powder_found
	
	filter_sprite.visible = Memory.filter_found



func move() -> void:
	
	if incapacitated:
		
		return
	
	var movement: Vector2 = Vector2(Input.get_axis("walkLeft", "walkRight"), Input.get_axis("walkFront", "walkBack"))

	if movement != Vector2.ZERO:
		
		velocity.x = movement.normalized().x * SPEED
		
		velocity.y = movement.normalized().y * SPEED
	
	else:
	
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
		velocity.y = move_toward(velocity.y, 0, SPEED)
	
	manege_rotation(movement)



func _ready() -> void:

	incapacitated = false
	
	player_sprite = $PlayerSprite

	animated_sprite = $PlayerAnimatedSprite

	kian_container = $Items/KianConteiner
	
	kian_container.z_index = 9

	modial_container = $Items/ModialConteiner
	
	modial_container.z_index = 9

	powder_container = $Items/PowderConteiner
	
	powder_container.z_index = 9

	filter_container = $Items/FilterConteiner
	
	filter_container.z_index = 9
	
	hp_bar = $HP/Current
	
	Memory.player_hp = Memory.player_hp if Memory.player_hp > 0 else full_hp
	
	update_health_bar()
	
	direction = "down"

	z_index = 1
	
	setup_item_sprites()
	
	Memory.player = self



func _physics_process(_delta: float) -> void:

	move()
	
	manege_items()

	move_and_slide()



func chose_sprite() -> void:
	
	player_sprite.texture = load("res://Characters/CharacterImages/Guigui-chan/Guigui-chanSpriteSheet.png")



func heal(heal_amount: int) -> void:
	
	Memory.player_hp += heal_amount
	
	if Memory.player_hp > full_hp:
		
		Memory.player_hp = full_hp
	
	update_health_bar()



func damage(damage_amount: int) -> void:
	
	Memory.player_hp = Memory.player_hp - damage_amount
	
	if Memory.player_hp <= 0:
		
		die()
		
	else:
		
		update_health_bar()



func die() -> void:
	
	get_tree().change_scene_to_file("res://Spaces/SpaceScenes/Menu/game_over.tscn")
	
	Memory.reset()



func update_health_bar():

	var ratio: float = float(Memory.player_hp) / full_hp

	hp_bar.scale.x = ratio

	if ratio > 0.6:

		hp_bar.color = Color(0,1,0)

	elif ratio > 0.3:

		hp_bar.color = Color(1,1,0)

	else:

		hp_bar.color = Color(1,0,0)



func change_animation(animation: String) -> void:
	
	animated_sprite.play(animation)



func manege_rotation(movement: Vector2) -> void:

	var state: String = "walking" if movement != Vector2.ZERO else "idle"

	if movement.y < 0:

		direction = "up"

	elif movement.y > 0:

		direction = "down"

	elif movement.x > 0:

		direction = "right"

	elif movement.x < 0:

		direction = "left"
	
	change_animation(state + '_' + direction)



func fall() -> void:
	
	incapacitated = true
	
	velocity = velocity * 0.1
	
	change_animation("falling_" + direction)
