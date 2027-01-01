extends CanvasLayer

@export_file("*.tscn") var main_menu_scene: String = "res://scenes/MainMenu.tscn"

@onready var overlay: ColorRect = $Overlay
@onready var box: VBoxContainer = $Overlay/CenterContainer/VBoxContainer
@onready var title: Label = $Overlay/CenterContainer/VBoxContainer/Title
@onready var resume_button: Button = $Overlay/CenterContainer/VBoxContainer/ResumeButton
@onready var restart_button: Button = $Overlay/CenterContainer/VBoxContainer/RestartButton
@onready var main_menu_button: Button = $Overlay/CenterContainer/VBoxContainer/MainMenuButton

var pause_button: Button


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS  # Keep working while paused
	resume_button.pressed.connect(_on_resume_pressed)
	restart_button.pressed.connect(_on_restart_pressed)
	main_menu_button.pressed.connect(_on_main_menu_pressed)
	_apply_style()
	_make_pause_button()
	hide()


func _process(_delta: float) -> void:
	# Hidden while the Pause Menu or Victory Screen is up
	pause_button.visible = not get_tree().paused


func _unhandled_input(event: InputEvent) -> void:
	# "ui_cancel" is built into Godot and uses the Escape key
	if not event.is_action_pressed("ui_cancel") or event.is_echo():
		return

	if visible:
		_resume()
	else:
		_pause()

	get_viewport().set_input_as_handled()


func _pause() -> void:
	if get_tree().paused:  # Don't open over the Victory Screen
		return
	show()
	get_tree().paused = true


# Its own CanvasLayer, so it stays visible while the Pause Menu is hidden
func _make_pause_button() -> void:
	var button_layer := CanvasLayer.new()
	add_child(button_layer)
	pause_button = Button.new()
	pause_button.text = "Pause"
	pause_button.position = Vector2(568, 8)
	pause_button.size = Vector2(64, 28)
	pause_button.focus_mode = Control.FOCUS_NONE  # Space must only jump
	pause_button.add_theme_stylebox_override("normal", _make_box("14143a", "b026ff"))
	pause_button.add_theme_stylebox_override("hover", _make_box("2a1055", "00e5ff"))
	pause_button.add_theme_stylebox_override("pressed", _make_box("0066ff", "00e5ff"))
	pause_button.add_theme_color_override("font_color", Color("00e5ff"))
	pause_button.pressed.connect(_on_pause_button_pressed)
	button_layer.add_child(pause_button)


func _on_pause_button_pressed() -> void:
	Sfx.play_click()
	_pause()


func _resume() -> void:
	hide()
	get_tree().paused = false


func _on_resume_pressed() -> void:
	Sfx.play_click()
	_resume()


func _on_restart_pressed() -> void:
	Sfx.play_click()
	_resume()
	get_tree().reload_current_scene()


func _on_main_menu_pressed() -> void:
	Sfx.play_click()
	_resume()
	get_tree().change_scene_to_file(main_menu_scene)


func _apply_style() -> void:
	overlay.color = Color("0b0b1ad9")  # Navy, slightly see-through
	box.add_theme_constant_override("separation", 12)
	title.add_theme_font_size_override("font_size", 40)
	title.add_theme_color_override("font_color", Color("00e5ff"))
	title.add_theme_color_override("font_outline_color", Color("b026ff"))
	title.add_theme_constant_override("outline_size", 8)

	for button: Button in [resume_button, restart_button, main_menu_button]:
		button.custom_minimum_size = Vector2(180, 40)
		button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		button.add_theme_stylebox_override("normal", _make_box("14143a", "b026ff"))
		button.add_theme_stylebox_override("hover", _make_box("2a1055", "00e5ff"))
		button.add_theme_stylebox_override("pressed", _make_box("0066ff", "00e5ff"))
		button.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
		button.add_theme_color_override("font_color", Color("00e5ff"))
		button.add_theme_color_override("font_hover_color", Color.WHITE)


func _make_box(fill: String, border: String) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = Color(fill)
	style.border_color = Color(border)
	style.set_border_width_all(2)
	return style
