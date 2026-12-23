extends Node2D

@export_group("Sparks")
@export var spark_color: Color = Color("00e5ff")
@export_range(2, 12, 1) var spark_count: int = 6
@export_range(0.5, 5.0, 0.5) var spin_speed: float = 2.0

@export_group("Orbit")
@export var orbit_size: Vector2 = Vector2(11, 14)

var angle: float = 0.0


func _process(delta: float) -> void:
	angle += spin_speed * delta  # Turn a little each frame
	queue_redraw()  # Ask Godot to run _draw() again


func _draw() -> void:
	for i: int in spark_count:
		# TAU is one full circle, so this spaces the sparks evenly
		var spark_angle: float = angle + TAU * i / spark_count
		var spot: Vector2 = Vector2(cos(spark_angle), sin(spark_angle)) * orbit_size
		# round() keeps each spark on whole pixels
		draw_rect(Rect2(spot.round() - Vector2.ONE, Vector2(2, 2)), spark_color)
