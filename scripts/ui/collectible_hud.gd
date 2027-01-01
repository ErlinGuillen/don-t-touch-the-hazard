extends CanvasLayer

var _count: int = 0
var _total: int = 0
var _label: Label


func _ready() -> void:
	layer = 20  # Stays visible over the Victory Screen
	add_to_group("collectible_hud")
	_label = Label.new()
	_label.position = Vector2(8, 8)
	_label.add_theme_color_override("font_color", Color("00e5ff"))
	_label.add_theme_color_override("font_outline_color", Color("b026ff"))
	_label.add_theme_constant_override("outline_size", 4)
	add_child(_label)
	_setup.call_deferred()  # Wait for all gems to be ready


func _setup() -> void:
	var level: String = get_tree().current_scene.scene_file_path
	var saved: Array = LevelProgress.collected_ids(level)
	for item in get_tree().get_nodes_in_group("collectibles"):
		_total += 1
		if saved.has(String(item.name)):  # Already collected earlier
			_count += 1
			item.queue_free()
		else:
			item.collected.connect(_on_collected)
	LevelProgress.save_total(level, _total)
	_update_label()


func _on_collected() -> void:
	_count += 1
	_update_label()


func _update_label() -> void:
	_label.text = "COLLECTIBLES: %d/%d" % [_count, _total]
	if _total > 0 and _count == _total:
		_label.text += "\n★ ALL COLLECTED! ★"
		_label.add_theme_color_override("font_color", Color("ffe066"))
