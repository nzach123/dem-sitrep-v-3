extends Node

const SETTINGS_PATH = "user://setings.cfg"
var _config := ConfigFile.new()

var _settings: Dictionary = {
	"audio": { "Master": 1.0, "Music": 1.0, "SFX" : 1.0},
	"display": {
		"window_mode": DisplayServer.WINDOW_MODE_WINDOWED,
		"resolution": Vector2i(1280, 720)
	}
	
}

func _ready() -> void:
	load_settings()
	apply_all_settings()
	

func save_settings() -> void:
	for section in _settings.keys():
		for key in _settings[section].keys():
			_config.set_value(section, key, _settings[section][key])
	_config.save(SETTINGS_PATH)

func load_settings() -> void:
	if _config.load(SETTINGS_PATH) != OK:
		apply_all_settings()
		return

	for section in _settings:
		for key in _settings[section]:
			var current_value = _settings[section][key]
			_settings[section][key] = _config.get_value(section, key, current_value)
	apply_all_settings()
	
func apply_all_settings() -> void:
	# Audio Application
	for bus_name in _settings["audio"].keys():
		var bus_index = AudioServer.get_bus_index(bus_name)
		if bus_index != -1:
			var db = linear_to_db(_settings["audio"][bus_name])
			AudioServer.set_bus_volume_db(bus_index, db)
			
	# Display Application	
	if not OS.has_feature("editor"): 
		DisplayServer.window_set_mode(_settings["display"]["window_mode"])
		DisplayServer.window_set_size(_settings["display"]["resolution"])
	
