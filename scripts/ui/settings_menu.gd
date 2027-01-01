extends Control

@export_group("Navigation")
@export_file("*.tscn") var main_menu_scene: String = "res://scenes/ui/MainMenu.tscn"

@export_group("Colors")
@export var accent_color: Color = Color("00e5ff")
@export var border_color: Color = Color("b026ff")

@onready var title: Label = $CenterContainer/VBoxContainer/Title
@onready var master_label: Label = $CenterContainer/VBoxContainer/MasterLabel
@onready var sfx_label: Label = $CenterContainer/VBoxContainer/SfxLabel
@onready var master_slider: HSlider = $CenterContainer/VBoxContainer/MasterSlider
@onready var sfx_slider: HSlider = $CenterContainer/VBoxContainer/SfxSlider
@onready var back_button: Button = $CenterContainer/VBoxContainer/BackButton

# Find each audio bus by its name
@onready var master_bus: int = AudioServer.get_bus_index("Master")
@onready var sfx_bus: int = AudioServer.get_bus_index("SFX")


func _ready() -> void:
	_apply_style()

	# Show the current volumes before listening for changes
	master_slider.value = AudioServer.get_bus_volume_linear(master_bus)
	sfx_slider.value = AudioServer.get_bus_volume_linear(sfx_bus)

	master_slider.value_changed.connect(_on_master_changed)
	sfx_slider.value_changed.connect(_on_sfx_changed)
	sfx_slider.drag_ended.connect(_on_sfx_drag_ended)
	back_button.pressed.connect(_on_back_pressed)


func _on_master_changed(value: float) -> void:
	AudioServer.set_bus_volume_linear(master_bus, value)
	LevelProgress.save_volume("Master", value)


func _on_sfx_changed(value: float) -> void:
	AudioServer.set_bus_volume_linear(sfx_bus, value)
	LevelProgress.save_volume("SFX", value)

# Play a sample when the player lets go, so they can hear the level
func _on_sfx_drag_ended(_value_changed: bool) -> void:
	Sfx.play_click()


func _on_back_pressed() -> void:
	Sfx.play_click()
	get_tree().change_scene_to_file(main_menu_scene)


func _apply_style() -> void:
	title.add_theme_font_size_override("font_size", 40)
	title.add_theme_color_override("font_color", accent_color)
	title.add_theme_color_override("font_outline_color", border_color)
	title.add_theme_constant_override("outline_size", 8)

	master_label.add_theme_color_override("font_color", accent_color)
	sfx_label.add_theme_color_override("font_color", accent_color)

	for slider: HSlider in [master_slider, sfx_slider]:
		slider.add_theme_stylebox_override("slider", _make_box(Color("14143a"), border_color))
		slider.add_theme_stylebox_override("grabber_area", _make_box(accent_color, border_color))
		slider.add_theme_stylebox_override("grabber_area_highlight", _make_box(Color.WHITE, accent_color))

	back_button.custom_minimum_size = Vector2(180, 40)
	back_button.add_theme_stylebox_override("normal", _make_box(Color("14143a"), border_color))
	back_button.add_theme_stylebox_override("hover", _make_box(Color("2a1055"), accent_color))
	back_button.add_theme_stylebox_override("pressed", _make_box(Color("0066ff"), accent_color))
	back_button.add_theme_color_override("font_color", accent_color)
	back_button.add_theme_color_override("font_hover_color", Color.WHITE)


func _make_box(fill: Color, border: Color) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = fill
	style.border_color = border
	style.set_border_width_all(2)
	style.content_margin_top = 4.0  # Gives the slider track some thickness
	style.content_margin_bottom = 4.0
	return style
