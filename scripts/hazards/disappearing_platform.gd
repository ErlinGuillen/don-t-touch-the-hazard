extends StaticBody2D
# Stand on it: it blinks, vanishes, then comes back.

enum State { SOLID, WARNING, GONE }

@export_range(0.2, 3.0, 0.1) var warning_time: float = 0.8
@export_range(0.5, 10.0, 0.5) var return_delay: float = 2.0

var _state: State = State.SOLID
var _timer: float = 0.0

@onready var shape: CollisionShape2D = $CollisionShape2D
@onready var detector: Area2D = $Detector


func _physics_process(delta: float) -> void:
	_timer -= delta
	match _state:
		State.SOLID:
			for body in detector.get_overlapping_bodies():
				if body.is_in_group("player") and body.is_on_floor():
					_state = State.WARNING
					_timer = warning_time
		State.WARNING:
			if _timer <= 0.0:
				_state = State.GONE
				_timer = return_delay
				shape.set_deferred("disabled", true)
		State.GONE:
			# Wait until the player is out of the way before coming back
			if _timer <= 0.0 and detector.get_overlapping_bodies().is_empty():
				_state = State.SOLID
				shape.set_deferred("disabled", false)
	queue_redraw()


func _draw() -> void:
	var edge := Color("00e5ff")
	var fill := Color("2a1055")
	if _state == State.WARNING:
		# Blink yellow as a warning
		edge = Color("ffe066") if int(_timer * 10.0) % 2 == 0 else Color("ff8a00")
	elif _state == State.GONE:
		edge = Color(0.0, 0.9, 1.0, 0.2)
		fill = Color(0.0, 0.0, 0.0, 0.0)
	draw_rect(Rect2(-30, -6, 60, 12), fill)
	draw_rect(Rect2(-30, -6, 60, 2), edge)
