extends Node

const SessionContextScript = preload("uid://cfag50du5ce45")

signal pause_toggle(is_paused: bool)

enum Difficulty {LOW, MED, HIGH}
var current_difficulty: Difficulty = Difficulty.LOW

const DIFFICULTY_CONFIG: Dictionary = {
	Difficulty.LOW: {"question_count": 10, "time": 15.0, "trust_lost": 10},
	Difficulty.MED: {"question_count": 25, "time": 12.0, "trust_lost": 10},
	Difficulty.HIGH: {"question_count": 75, "time": 10.0, "trust_lost": 10},
}

# State
var session = SessionContextScript.new()
var game_paused: bool = false
var question_pool: Array[Dictionary] = []

var scene_transition_provider = null

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	
func start_new_session() -> void:
	session = SessionContextScript.new()
	
func toggle_pause() -> void:
	game_paused = !game_paused
	get_tree().paused = game_paused
	pause_toggle.emit(game_paused)
	
	if game_paused:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		toggle_pause()
