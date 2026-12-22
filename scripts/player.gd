extends CharacterBody2D

@export_group("Movement")
@export_range(50.0, 400.0, 10.0) var speed: float = 150.0

@export_group("Jumping")
@export_range(100.0, 600.0, 10.0) var jump_strength: float = 300.0

@onready var sprite: Sprite2D = $Sprite2D


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = -jump_strength

	var direction: float = Input.get_axis("move_left", "move_right")
	velocity.x = direction * speed

	if direction != 0.0:
		sprite.flip_h = direction < 0.0

	move_and_slide()
