shader_type spatial;

uniform int points_mult=2;
const int POINT_COUNT = 30;
uniform float area_size = 2.0; 
uniform float cell_contrast = 1.0;

varying vec2 v_local_xz;

void fill_points(inout vec2 points[POINT_COUNT], float span) {
	for (int i = 0; i < POINT_COUNT; i++) {
		float fi = float(i);
		float x = sin(fi * 12.9898 + 1.23) * 43758.5453;
		float z = cos(fi * 78.233 + 4.56) * 24634.6345;
		points[i] = vec2(fract(x), fract(z)) * 2.0 * span - span;
	}
}

void vertex() {
	v_local_xz = VERTEX.xz;
}

void fragment() {
	vec2 points[POINT_COUNT];
	fill_points(points, area_size);

	float min_dist = 1e6;
	int closest_idx = 0;

	for (int i = 0; i < POINT_COUNT; i++) {
		float dist = distance(v_local_xz, points[i]);
		if (dist < min_dist) {
			min_dist = dist;
			closest_idx = i;
		}
	}

	float cell_tint = float(closest_idx) / float(POINT_COUNT);
	float falloff = clamp(min_dist * cell_contrast, 0.0, 1.0);
	ALBEDO = vec3(cell_tint, falloff, 1.0 - cell_tint);
}