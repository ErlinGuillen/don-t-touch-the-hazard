extends Control

@export_group("Navigation")
@export_file("*.tscn") var first_level: String = "res://scenes/levels/Level01.tscn"
@export_file("*.tscn") var settings_scene: String = "res://scenes/ui/SettingsMenu.tscn"

@export_group("Colors")
@export var accent_color: Color = Color("00e5ff")
@export var border_color: Color = Color("b026ff")

@onready var play_button: Button = $CenterContainer/VBoxContainer/PlayButton
@onready var settings_button: Button = $CenterContainer/VBoxContainer/SettingsButton
@onready var quit_button: Button = $CenterContainer/VBoxContainer/QuitButton
@onready var level_select_button: Button = $CenterContainer/VBoxContainer/LevelSelectButton

func _ready() -> void:
	_style_button(play_button)
	_style_button(settings_button)
	_style_button(quit_button)
	_style_button(level_select_button)

	play_button.pressed.connect(_on_play_pressed)
	settings_button.pressed.connect(_on_settings_pressed)
	quit_button.pressed.connect(_on_quit_pressed)
	level_select_button.pressed.connect(_on_level_select_pressed)

	# A browser game can't close its own tab, so hide Quit on the Web
	if OS.has_feature("web"):
		quit_button.hide()


func _on_play_pressed() -> void:
	Sfx.play_click()
	get_tree().change_scene_to_file(first_level)


func _on_settings_pressed() -> void:
	Sfx.play_click()
	get_tree().change_scene_to_file(settings_scene)


func _on_quit_pressed() -> void:
	get_tree().quit()
	
	
func _on_level_select_pressed() -> void:
	Sfx.play_click()
	get_tree().change_scene_to_file("res://scenes/ui/LevelSelect.tscn")


func _style_button(button: Button) -> void:
	button.add_theme_stylebox_override("normal", _make_box(Color("14143a"), border_color))
	button.add_theme_stylebox_override("hover", _make_box(Color("2a1055"), accent_color))
	button.add_theme_stylebox_override("pressed", _make_box(Color("0066ff"), accent_color))
	button.add_theme_stylebox_override("disabled", _make_box(Color("101022"), Color("3a2a55")))
	button.add_theme_color_override("font_color", accent_color)
	button.add_theme_color_override("font_hover_color", Color.WHITE)


# Builds one button background with a neon border
func _make_box(fill: Color, border: Color) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = fill
	style.border_color = border
	style.set_border_width_all(2)
	return style
