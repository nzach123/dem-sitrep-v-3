shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;

uniform float pixel_size : hint_range(1.0, 128.0) = 1.0;

void fragment() {
	vec2 screen_res = 1.0 / SCREEN_PIXEL_SIZE;
	vec2 pixel_coord = SCREEN_UV * screen_res;
	vec2 grid_coord = floor(pixel_coord / screen_res) * pixel_size;
	vec2 final_uv = grid_coord / screen_res;
	vec2 half_pixel = (vec2(pixel_size) / screen_res) * 0.5;

	COLOR = texture(screen_texture, final_uv + half_pixel);


}