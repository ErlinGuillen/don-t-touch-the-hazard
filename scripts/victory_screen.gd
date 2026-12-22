class_name VictoryScreen
extends CanvasLayer

@onready var replay_button: Button = $Overlay/CenterContainer/VBoxContainer/ReplayButton


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	replay_button.pressed.connect(_on_replay_pressed)
	hide()


func show_screen() -> void:
	show()
	get_tree().paused = true


func _on_replay_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
