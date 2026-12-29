class_name LevelProgress
extends RefCounted

const SAVE_PATH := "user://progress.cfg"

# Add new levels here, in order
const LEVELS: Array[String] = [
	"res://scenes/levels/Level01.tscn",
	"res://scenes/Level02.tscn",
	"res://scenes/Level03.tscn",
]


static func unlocked_count() -> int:
	var file := ConfigFile.new()
	file.load(SAVE_PATH)  # No file yet just gives 1
	return file.get_value("progress", "unlocked", 1)


static func complete(level_path: String) -> void:
	var index: int = LEVELS.find(level_path)
	if index == -1:
		return
	var count: int = mini(index + 2, LEVELS.size())
	if count > unlocked_count():
		var file := ConfigFile.new()
		file.set_value("progress", "unlocked", count)
		file.save(SAVE_PATH)
