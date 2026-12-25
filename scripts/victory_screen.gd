class_name VictoryScreen
extends CanvasLayer

@export_group("Navigation")
@export_file("*.tscn") var main_menu_scene: String = "res://scenes/MainMenu.tscn"

@export_group("Colors")
@export var overlay_color: Color = Color("0b0b1ae6")
@export var accent_color: Color = Color("00e5ff")
@export var border_color: Color = Color("b026ff")

@export_group("Layout")
@export_range(8, 48, 4) var spacing: int = 24

@export_group("Sound")
@export var victory_stream: AudioStream
@export_range(-40.0, 6.0, 1.0) var victory_volume_db: float = -8.0

@onready var overlay: ColorRect = $Overlay
@onready var box: VBoxContainer = $Overlay/CenterContainer/VBoxContainer
@onready var title: Label = $Overlay/CenterContainer/VBoxContainer/Title
@onready var replay_button: Button = $Overlay/CenterContainer/VBoxContainer/ReplayButton
@onready var main_menu_button: Button = $Overlay/CenterContainer/VBoxContainer/MainMenuButton
@onready var victory_sound: AudioStreamPlayer = $VictorySound


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	victory_sound.stream = victory_stream
	victory_sound.volume_db = victory_volume_db
	replay_button.pressed.connect(_on_replay_pressed)
	main_menu_button.pressed.connect(_on_main_menu_pressed)
	_apply_style()
	hide()


func show_screen() -> void:
	if visible:
		return  # Already showing, so don't play the sound twice
	show()
	victory_sound.play()
	get_tree().paused = true


func _on_replay_pressed() -> void:
	Sfx.play_click()
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_main_menu_pressed() -> void:
	Sfx.play_click()
	get_tree().paused = false
	get_tree().change_scene_to_file(main_menu_scene)
	

func _apply_style() -> void:
	overlay.color = overlay_color
	box.add_theme_constant_override("separation", spacing)

	title.add_theme_color_override("font_color", accent_color)
	title.add_theme_color_override("font_outline_color", border_color)
	title.add_theme_constant_override("outline_size", 8)

	_style_button(replay_button)
	_style_button(main_menu_button)


# Both buttons share this look
func _style_button(button: Button) -> void:
	button.custom_minimum_size = Vector2(160, 40)
	button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	button.add_theme_stylebox_override("normal", _make_box(Color("14143a"), border_color))
	button.add_theme_stylebox_override("hover", _make_box(Color("2a1055"), accent_color))
	button.add_theme_stylebox_override("pressed", _make_box(Color("0066ff"), accent_color))
	button.add_theme_color_override("font_color", accent_color)
	button.add_theme_color_override("font_hover_color", Color.WHITE)


func _make_box(fill: Color, border: Color) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = fill
	style.border_color = border
	style.set_border_width_all(2)
	return style
