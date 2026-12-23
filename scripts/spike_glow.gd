extends Node2D

@export_group("Glow")
@export var glow_color: Color = Color("ff2244")

@export_group("Pulse")
@export_range(0.2, 2.0, 0.1) var pulse_time: float = 0.8
@export_range(0.1, 1.0, 0.05) var dimmest: float = 0.4


func _ready() -> void:
	# A tween changes a value smoothly over time. This one repeats forever.
	var tween: Tween = create_tween().set_loops()
	tween.tween_property(self, "modulate:a", dimmest, pulse_time)
	tween.tween_property(self, "modulate:a", 1.0, pulse_time)


func _draw() -> void:
	var color: Color = glow_color
	color.a = 0.2  # Mostly see-through

	# A large faint triangle, then a smaller one on top for a brighter middle
	draw_colored_polygon(PackedVector2Array([
		Vector2(0, -11), Vector2(11, 8), Vector2(-11, 8)]), color)
	draw_colored_polygon(PackedVector2Array([
		Vector2(0, -8), Vector2(9, 8), Vector2(-9, 8)]), color)
