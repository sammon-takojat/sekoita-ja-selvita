shader_type spatial;

uniform vec3 hit_position;
uniform float start_time;
uniform vec4 set_color;
uniform vec4 base_color;

uniform float radius = 0.01;
uniform float fade = 0.005;


varying vec3 local_position;

// gets the local position of the vertex and stores it for use in the fragments shader
// the VERTEX built-in in the fragment shader is in view space and not local
void vertex() {
    local_position = VERTEX;
}

//checks distance from the hit position and gets strength based on that and multiplies the pH color by the strength and mixes with base_color
void fragment() {
	float dist = distance(local_position, hit_position);
	
	float radius_mult = smoothstep(0.0, 3.0, TIME - start_time);
	float curr_radius = radius + radius * radius_mult;
	
	float strength = 1.0 - smoothstep(curr_radius - fade, curr_radius, dist);

	ALBEDO = mix(base_color.rgb, set_color.rgb, strength);
}
