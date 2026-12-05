shader_type spatial;

uniform float frequency = 1.0;
uniform uint hash_seed= 0;
struct Hasher{
	uint bits;
};

Hasher new_hasher(){
	return Hasher(hash_seed+3266489917u);
}
Hasher hasher(Hasher h, float f){
	h.bits += floatBitsToUint(f) * (hash_seed+ 3266489917u);
	h.bits= (h.bits<<17u)|(h.bits>>32u-17u);
	h.bits *= 668265263u;
	h.bits ^= h.bits >> 13u;
	h.bits *= 3266489917u;
	h.bits ^= h.bits >> 16u;
	return h;
}
uint hash(Hasher h) {
	h.bits ^= h.bits >> 15u;
	h.bits *= 2246822519u;

	return h.bits;
}

float hash_to_float(uint hash) {
	hash &= 3u;
	return float(hash) / 3.0;
}

void fragment() {
	vec2 coordinates = floor(frequency *(UV-0.5));
	Hasher h = new_hasher();
	h= hasher(h, coordinates.x);
	h = hasher(h, coordinates.y);

	uint hash = hash(h);
	hash >>= uint(float(UV.y*32.0));
	float value = hash_to_float(hash);
	ALBEDO = vec3(value);
}