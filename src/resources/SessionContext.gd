class_name SessionContext
extends Node

# Stores session data

@export var current_score: int = 0
@export var correct_answer_count: int = 0
@export var total_population: int = 0
@export var citizens_saved: int = 0
@export var casualies_count: int = 0
@export var rescue_multiplier: float = 1.0

# Log of every question answered
@export var session_log: Array[Dictionary] = []

func reset() -> void:
	current_score = 0
	correct_answer_count = 0
	total_population = 0
	citizens_saved = 0
	casualies_count = 0
	rescue_multiplier = 1.0

func add_correct_answer() -> void:
	correct_answer_count += 1
	
func log_attempt(question_text: String, user_choice: String, correct_answer: String, is_correct: bool) -> void:
	session_log.append({
		"question": question_text,
		"user_choice": user_choice,
		"correct_answer": correct_answer,
		"is_correct": is_correct
	})

	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
