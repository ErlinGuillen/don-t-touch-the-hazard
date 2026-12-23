class_name VictoryScreen
extends CanvasLayer

@export_group("Colors")
@export var overlay_color: Color = Color("0b0b1ae6")
@export var accent_color: Color = Color("00e5ff")

@export_group("Layout")
@export_range(8, 48, 4) var spacing: int = 24

@onready var overlay: ColorRect = $Overlay
@onready var box: VBoxContainer = $Overlay/CenterContainer/VBoxContainer
@onready var title: Label = $Overlay/CenterContainer/VBoxContainer/Title
@onready var replay_button: Button = $Overlay/CenterContainer/VBoxContainer/ReplayButton


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	replay_button.pressed.connect(_on_replay_pressed)
	_apply_style()
	hide()


func show_screen() -> void:
	show()
	get_tree().paused = true


func _on_replay_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


func _apply_style() -> void:
	overlay.color = overlay_color
	box.add_theme_constant_override("separation", spacing)

	# Soft-looking outline around the title
	title.add_theme_color_override("font_color", accent_color)
	title.add_theme_color_override("font_outline_color", Color("0066ff"))
	title.add_theme_constant_override("outline_size", 8)

	# The button's look: normally, under the mouse, and while clicked
	replay_button.custom_minimum_size = Vector2(160, 40)
	replay_button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	replay_button.add_theme_stylebox_override("normal", _make_box(Color("14143a")))
	replay_button.add_theme_stylebox_override("hover", _make_box(Color("123a5c")))
	replay_button.add_theme_stylebox_override("pressed", _make_box(Color("0066ff")))
	replay_button.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
	replay_button.add_theme_color_override("font_color", accent_color)
	replay_button.add_theme_color_override("font_hover_color", Color.WHITE)


# Builds one button background with a neon border
func _make_box(fill: Color) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = fill
	style.border_color = accent_color
	style.set_border_width_all(2)
	return style
