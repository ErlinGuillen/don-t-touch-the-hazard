extends CharacterBody2D

@export_group("Movement")
@export_range(50.0, 400.0, 10.0) var speed: float = 150.0

@export_group("Jumping")
@export_range(100.0, 600.0, 10.0) var jump_strength: float = 300.0

@export_group("Sounds")
@export var jump_stream: AudioStream
@export var land_stream: AudioStream
@export_range(-40.0, 6.0, 1.0) var jump_volume_db: float = -8.0
@export_range(-40.0, 6.0, 1.0) var land_volume_db: float = -12.0
# Ignores tiny drops, such as the one when the level starts
@export_range(0.0, 400.0, 10.0) var min_landing_speed: float = 200.0

@onready var sprite: Sprite2D = $Sprite2D
@onready var jump_sound: AudioStreamPlayer = $JumpSound
@onready var land_sound: AudioStreamPlayer = $LandSound

var respawn_position: Vector2
var is_respawning: bool = false

@export var death_bottom: Texture2D
@export var death_side: Texture2D
@export var death_top: Texture2D

func _ready() -> void:
	respawn_position = global_position
	jump_sound.stream = jump_stream
	jump_sound.volume_db = jump_volume_db
	land_sound.stream = land_stream
	land_sound.volume_db = land_volume_db


func _physics_process(delta: float) -> void:
	if is_respawning:  # Stand still while dying
		return
		
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = -jump_strength
		jump_sound.play()

	var direction: float = Input.get_axis("move_left", "move_right")
	velocity.x = direction * speed

	if direction != 0.0:
		sprite.flip_h = direction < 0.0

	# Remember these before moving, so we can tell if we just landed
	var was_in_air: bool = not is_on_floor()
	var fall_speed: float = velocity.y

	move_and_slide()

	if was_in_air and is_on_floor() and fall_speed >= min_landing_speed:
		land_sound.play()
		

func set_checkpoint(new_position: Vector2) -> void:
	respawn_position = new_position


func respawn(hazard: Node2D) -> void:
	if is_respawning:
		return
	is_respawning = true
	Sfx.play_hazard()

	var offset: Vector2 = hazard.global_position - global_position
	var death: Sprite2D = $DeathSprite
	death.flip_h = false
	if hazard.name == "FallZone":
		death.texture = death_bottom
	elif absf(offset.x) > absf(offset.y):
		death.texture = death_side
		death.flip_h = offset.x > 0.0  # Mirror for the right side
	elif offset.y > 0.0:
		death.texture = death_bottom
	else:
		death.texture = death_top

	death.frame = 0
	death.show()
	$Sprite2D.hide()
	$Glow.hide()

	var tween := create_tween()
	tween.tween_property(death, "frame", 8, 0.25)
	tween.tween_callback(_move_to_respawn)
	

func _move_to_respawn() -> void:
	global_position = respawn_position
	velocity = Vector2.ZERO
	reset_physics_interpolation()
	$DeathSprite.hide()
	$Sprite2D.show()
	$Glow.show()
	await get_tree().physics_frame
	await get_tree().physics_frame
	is_respawning = false
