extends Node2D

@export_group("Puff")
@export var puff_color: Color = Color("00e5ff")
@export_range(0.1, 0.6, 0.05) var duration: float = 0.25
@export_range(6.0, 30.0, 1.0) var spread: float = 16.0

@onready var player: CharacterBody2D = get_parent()

var was_on_floor: bool = true
var time_left: float = 0.0
var landing_spot: Vector2 = Vector2.ZERO


func _ready() -> void:
	top_level = true  # Stay where we landed instead of following the player


func _physics_process(_delta: float) -> void:
	var on_floor: bool = player.is_on_floor()
	# Landed means: on the floor now, but not a moment ago
	if on_floor and not was_on_floor:
		landing_spot = player.global_position + Vector2(0, 7)  # The orb's feet
		time_left = duration
	was_on_floor = on_floor


func _process(delta: float) -> void:
	time_left = maxf(time_left - delta, 0.0)
	queue_redraw()


func _draw() -> void:
	if time_left <= 0.0:
		return  # Nothing to draw

	var progress: float = 1.0 - time_left / duration  # Goes from 0 to 1
	var color: Color = puff_color
	color.a = 1.0 - progress  # Fade out

	for side: float in [-1.0, -0.5, 0.5, 1.0]:
		var offset := Vector2(side * spread * progress, -4.0 * progress * absf(side))
		draw_rect(Rect2((landing_spot + offset).round() - Vector2(1, 2), Vector2(2, 2)), color)
