extends Area2D

@export var raise_time: float = 0.8

var _active: bool = false

@onready var sprite: Sprite2D = $Sprite2D


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if _active or not body.is_in_group("player"):
		return
	_active = true
	body.set_checkpoint(global_position)
	Sfx.play_click()
	# Plays frames 0 to 15 once, then stays on the green flag
	create_tween().tween_property(sprite, "frame", 15, raise_time)
