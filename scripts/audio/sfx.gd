extends Node

@export_group("Hazard")
@export var hazard_stream: AudioStream
@export_range(-40.0, 6.0, 1.0) var hazard_volume_db: float = -8.0

@export_group("Menu Click")
@export var click_stream: AudioStream
@export_range(-40.0, 6.0, 1.0) var click_volume_db: float = -10.0

@onready var hazard_sound: AudioStreamPlayer = $HazardSound
@onready var click_sound: AudioStreamPlayer = $ClickSound


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	hazard_sound.stream = hazard_stream
	hazard_sound.volume_db = hazard_volume_db
	click_sound.stream = click_stream
	click_sound.volume_db = click_volume_db
	for bus_name in ["Master", "SFX"]:
		var bus: int = AudioServer.get_bus_index(bus_name)
		AudioServer.set_bus_volume_linear(bus, LevelProgress.get_volume(bus_name))


func play_hazard() -> void:
	hazard_sound.play()


func play_click() -> void:
	click_sound.play()
