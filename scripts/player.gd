extends CharacterBody2D # Makes this script control a 2D character with built-in movement and collision.

@export_group("Movement") # Creates a Movement section in the Inspector.
@export_range(50.0, 400.0, 10.0) var speed: float = 150.0 # Controls horizontal movement speed (50–400).

@export_group("Jumping") # Creates a Jumping section in the Inspector.
@export_range(100.0, 600.0, 10.0) var jump_strength: float = 300.0 # Controls how strong the jump is (100–600).

@onready var sprite: Sprite2D = $Sprite2D # Gets the Sprite2D child node when this character is ready.

\
func _physics_process(delta: float) -> void: # Runs every physics frame; delta is the time between frames.

	if not is_on_floor(): # Checks if the character is NOT touching the floor.
		velocity += get_gravity() * delta # Applies gravity so the character falls naturally.

	if Input.is_action_just_pressed("jump") and is_on_floor(): # Checks if jump was just pressed while on the floor.
		velocity.y = -jump_strength # Makes the character jump upward (negative Y means up).

	var direction: float = Input.get_axis("move_left", "move_right") # Gets horizontal input: -1 (left), 0 (none), or 1 (right).
	velocity.x = direction * speed # Sets horizontal velocity based on input and movement speed.

	if direction != 0.0: # Checks if the character is moving horizontally.
		sprite.flip_h = direction < 0.0 # Flips the sprite when moving left; faces normally when moving right.

	move_and_slide() # Moves the character and automatically handles collisions.
