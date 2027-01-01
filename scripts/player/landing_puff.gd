extends Node2D

@export_group("Puff")
@export var puff_color: Color = Color("00e5ff")
@export_range(0.1, 0.6, 0.05) var duration: float = 0.25
@export_range(6.0, 30.0, 1.0) var spread: float = 16.0

@onready var player: CharacterBody2D = get_parent()

@export var puff_texture: Texture2D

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
	if time_left <= 0.0 or puff_texture == null:
		return  # Nothing to draw

	var progress: float = 1.0 - time_left / duration  # Goes from 0 to 1
	# Skip the two empty frames and play frames 2 to 9
	var frame: int = mini(2 + int(progress * 8.0), 9)
	var source := Rect2((frame % 2) * 24, int(frame / 2.0) * 3, 24, 3)
	var target := Rect2(landing_spot.round() - Vector2(12, 3), Vector2(24, 3))
	draw_texture_rect_region(puff_texture, target, source)
