shader_type canvas_item;

uniform bool flip_horizontal = true;
uniform bool flip_vertical = false;

uniform sampler2D screen_texture : hint_screen_texture, filter_linear_mipmap;

void fragment() {
	vec2 uv_offset = UV * 2.0 - 1.0;
	vec2 target_uv = SCREEN_UV;
	
	if (flip_horizontal) {
		target_uv.x -= (uv_offset.x * fwidth(SCREEN_UV.x) * (1.0 / fwidth(UV.x)));
	}
	if (flip_vertical) {
		target_uv.y -= (uv_offset.y * fwidth(SCREEN_UV.y) * (1.0 / fwidth(UV.y)));
	}
	
	COLOR = texture(screen_texture, target_uv);
}
