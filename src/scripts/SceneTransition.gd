extends ColorRect
class_name SceneTransitionManager

signal transition_halfway
signal transition_complete

@onready var color_rect: ColorRect = $ColorRect

@export_group("Animation Timing")
@export var step_duration_initial: float = 0.15
@export var step_duration_mid: float = 0.15
@export var step_duration_final: float = 0.10
@export var smooth_fade_duration: float = 0.10

const PIXEL_BLOCKY: float = 8.0
const PIXEL_COARSE: float = 4.0
const PIXEL_MEDIUM: float = 2.0
const PIXEL_SHARP: float = 1.0


func _ready() -> void:
	visible = false

func cover_screen() -> void:
	if not is_inside_tree(): 
		return
	
	_reset_to_initial_state()
	transition_halfway.emit()
	
func boot_sequence() -> void:
	if not is_inside_tree(): return
	
	_reset_to_initial_state()

	var tween = create_tween()
	
	# Add discrete resolution steps
	_add_step(tween, PIXEL_BLOCKY, step_duration_initial)
	_add_step(tween, PIXEL_COARSE, step_duration_mid)
	_add_step(tween, PIXEL_MEDIUM, step_duration_final)
	
	# Final smooth fade to sharp
	tween.tween_method(
		_set_pixel_size,
		PIXEL_MEDIUM,
		PIXEL_SHARP,
		smooth_fade_duration
	).set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_OUT)
	
	tween.tween_callback(hide)
	tween.tween_callback(transition_complete.emit)

func _reset_to_initial_state() -> void:
	visible = true
	_set_pixel_size(PIXEL_BLOCKY)

func _add_step(tween: Tween, size: float, duration: float) -> void:
	tween.tween_callback(_set_pixel_size.bind(size))
	tween.tween_interval(duration)

func _set_pixel_size(value: float) -> void:
	var mat = color_rect.material as ShaderMaterial
	if mat:
		mat.set_shader_parameter("pixel_size", value)
