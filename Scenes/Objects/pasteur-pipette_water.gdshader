shader_type spatial;
render_mode depth_prepass_alpha, unshaded;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	ALPHA = 0.5;
}
