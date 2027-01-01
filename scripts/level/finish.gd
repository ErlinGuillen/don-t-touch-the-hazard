extends Area2D

@export var victory_screen: VictoryScreen
@export var frames_per_second: float = 10.0

var _anim_time: float = 0.0

func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		victory_screen.show_screen.call_deferred()

func _process(delta: float) -> void:
	_anim_time += delta
	var sprite: Sprite2D = $Sprite2D
	# % goes back to frame 0 after the last frame
	sprite.frame = int(_anim_time * frames_per_second) % (sprite.hframes * sprite.vframes)
