
shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;
uniform float threshold : hint_range(0.0, 1.0) = 0.85;
uniform float softness : hint_range(0.001, 0.5) = 0.1;
uniform float speed : hint_range(0.0, 10.0) = 1.0;
uniform float steps : hint_range(1.0, 32.0) = 8.0;

vec3 hsv2rgb(vec3 c) {
	vec3 p = abs(fract(c.xxx + vec3(1.0, 2.0 / 3.0, 1.0 / 3.0)) * 6.0 - 3.0);
	return c.z * mix(vec3(1.0), clamp(p - 1.0, 0.0, 1.0), c.y);
}

void fragment() {
	vec3 c = texture(screen_texture, SCREEN_UV).rgb;

	float bright = min(c.r, min(c.g, c.b));
	float mask = smoothstep(threshold - softness, threshold + softness, bright);

	float hue = fract(floor(TIME * speed) / steps);
	vec3 rainbow = hsv2rgb(vec3(hue, 1.0, 1.0));
	COLOR = vec4(mix(c, rainbow, mask), 1.0);
}
