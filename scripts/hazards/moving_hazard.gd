extends "res://scripts/hazards/hazard.gd"
# Reuses hazard.gd, so touching this plays the same sound and restarts the level.

@export_range(10.0, 200.0, 5.0) var speed: float = 40.0
@export_range(16.0, 300.0, 1.0) var travel_distance: float = 74.0
@export var direction: Vector2 = Vector2.UP
@export var spin_speed: float = 6.0

var _start: Vector2
var _travelled: float = 0.0

@onready var sprite: Sprite2D = $Sprite2D


func _ready() -> void:
	super()
	_start = position


func _physics_process(delta: float) -> void:
	_travelled += speed * delta
	# pingpong() counts up to the distance, then back down, forever
	position = _start + direction.normalized() * pingpong(_travelled, travel_distance)
	sprite.rotation += spin_speed * delta  # Turn a little every frame
