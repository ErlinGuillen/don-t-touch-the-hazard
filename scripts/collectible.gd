extends Area2D

signal collected

@export var frames_per_second: float = 8.0

var _taken: bool = false
var _anim_time: float = 0.0

func _ready() -> void:
	add_to_group("collectibles")
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if _taken or not body.is_in_group("player"):
		return
	_taken = true
	LevelProgress.collect(get_tree().current_scene.scene_file_path, name)
	Sfx.play_click()
	collected.emit()
	queue_free()

func _process(delta: float) -> void:
	if not has_node("Sprite2D"):
		return
	_anim_time += delta
	var sprite: Sprite2D = $Sprite2D
	sprite.frame = int(_anim_time * frames_per_second) % sprite.hframes
