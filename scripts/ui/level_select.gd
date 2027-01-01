extends Control

@export_file("*.tscn") var main_menu_scene: String = "res://scenes/ui/MainMenu.tscn"

@onready var grid: GridContainer = $CenterContainer/VBoxContainer/LevelGrid
@onready var back_button: Button = $CenterContainer/VBoxContainer/BackButton


func _ready() -> void:
	var unlocked: int = LevelProgress.unlocked_count()
	for i in LevelProgress.LEVELS.size():
		var button := Button.new()
		button.disabled = i >= unlocked
		button.text = "Locked" if button.disabled else "Level %d" % (i + 1)
		button.pressed.connect(_on_level_pressed.bind(LevelProgress.LEVELS[i]))
		_style_button(button)
		grid.add_child(button)

	_style_button(back_button)
	back_button.pressed.connect(_on_back_pressed)


func _on_level_pressed(path: String) -> void:
	Sfx.play_click()
	get_tree().change_scene_to_file(path)


func _on_back_pressed() -> void:
	Sfx.play_click()
	get_tree().change_scene_to_file(main_menu_scene)


func _style_button(button: Button) -> void:
	button.custom_minimum_size = Vector2(120, 40)
	button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	button.add_theme_stylebox_override("normal", _make_box("14143a", "b026ff"))
	button.add_theme_stylebox_override("hover", _make_box("2a1055", "00e5ff"))
	button.add_theme_stylebox_override("pressed", _make_box("0066ff", "00e5ff"))
	button.add_theme_stylebox_override("disabled", _make_box("101022", "3a2a55"))
	button.add_theme_color_override("font_color", Color("00e5ff"))
	button.add_theme_color_override("font_hover_color", Color.WHITE)


func _make_box(fill: String, border: String) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = Color(fill)
	style.border_color = Color(border)
	style.set_border_width_all(2)
	return style
