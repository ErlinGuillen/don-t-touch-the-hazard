class_name LevelProgress
extends RefCounted
# The game's one save system. No autoload needed.

const SAVE_PATH := "user://progress.cfg"

# Add new levels here, in order
const LEVELS: Array[String] = [
	"res://scenes/levels/Level01.tscn",
	"res://scenes/levels/Level02.tscn",
	"res://scenes/levels/Level03.tscn",
	"res://scenes/levels/Level04.tscn",
	"res://scenes/levels/Level05.tscn",
]


static func _load() -> ConfigFile:
	var file := ConfigFile.new()
	var error: Error = file.load(SAVE_PATH)
	if error != OK and error != ERR_FILE_NOT_FOUND:
		# Damaged file: keep a copy, then start fresh
		DirAccess.copy_absolute(SAVE_PATH, SAVE_PATH + ".bak")
		file = ConfigFile.new()
	return file


static func _set_value(section: String, key: String, value: Variant) -> void:
	var file := _load()  # Load first, so nothing else gets erased
	file.set_value(section, key, value)
	file.save(SAVE_PATH)


static func unlocked_count() -> int:
	var count: int = int(_load().get_value("progress", "unlocked", 1))
	# A level finished before a new one was added still unlocks the next one
	for i in LEVELS.size():
		if is_completed(LEVELS[i]):
			count = maxi(count, i + 2)
	return clampi(count, 1, LEVELS.size())


static func complete(level_path: String) -> void:
	var index: int = LEVELS.find(level_path)
	if index == -1:
		return
	_set_value("completed", level_path, true)
	var count: int = mini(index + 2, LEVELS.size())
	if count > unlocked_count():
		_set_value("progress", "unlocked", count)


static func is_completed(level_path: String) -> bool:
	return _load().get_value("completed", level_path, false) == true


static func collected_ids(level_path: String) -> Array:
	var ids: Variant = _load().get_value("gems", level_path, [])
	return ids if ids is Array else []


static func collect(level_path: String, id: String) -> void:
	var ids: Array = collected_ids(level_path)
	if not ids.has(id):
		ids.append(id)
		_set_value("gems", level_path, ids)


static func save_total(level_path: String, total: int) -> void:
	_set_value("totals", level_path, total)


static func get_volume(bus_name: String) -> float:
	return clampf(float(_load().get_value("audio", bus_name, 1.0)), 0.0, 1.0)


static func save_volume(bus_name: String, value: float) -> void:
	_set_value("audio", bus_name, value)
