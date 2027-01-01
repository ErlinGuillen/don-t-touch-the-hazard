extends Node2D

@export_group("Glow")
@export var glow_color: Color = Color("00e5ff")
@export_range(8.0, 24.0, 1.0) var glow_radius: float = 13.0
@export_range(0.02, 0.3, 0.01) var glow_strength: float = 0.08


func _draw() -> void:
	var color: Color = glow_color
	color.a = glow_strength  # "a" is alpha: how see-through it is

	# Three stacked circles: they overlap most near the orb, so it's brighter there
	draw_circle(Vector2.ZERO, glow_radius, color)
	draw_circle(Vector2.ZERO, glow_radius * 0.8, color)
	draw_circle(Vector2.ZERO, glow_radius * 0.65, color)
