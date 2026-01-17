extends CanvasLayer

const CRT_SCREEN = preload("res://src/resources/shaders/crt_screen.gdshader")

var _overlay: ColorRect

func _ready() -> void:
	layer = 100
	process_mode = Node.PROCESS_MODE_ALWAYS
	setup_overlay()
	_overlay.visible = true
	
func setup_overlay() -> void:
	_overlay = ColorRect.new()
	_overlay.set_anchors_preset(Control.PRESET_FULL_RECT)
	_overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	
	
	if CRT_SCREEN:
		var mat = ShaderMaterial.new()
		mat.shader = CRT_SCREEN
		_overlay.material = mat
		mat.set_shader_parameter("overlay", true)
		mat.set_shader_parameter("scanlines_opacity", 0.4)
		mat.set_shader_parameter("warp_amount", 0.0)
		
	else:
		push_error("CRTOverlay: Could not load shader at " + str(CRT_SCREEN))
		
	add_child(_overlay)
	
