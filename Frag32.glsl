#version 140

uniform usampler2D planes;
in vec2 source_uv;
out vec4 frag_color;

void main() {
	vec2 uv = floor(source_uv/2);
	ivec2 charpos = ivec2(floor(uv/vec2(8,1)));
	int bitpos = int(floor(uv.x))&0x7;
	int lorow = int(texelFetch(planes,charpos,0).x);
	int index = int((lorow&(0x80>>bitpos)) != 0);
	
	frag_color = vec4(vec3(index),1);
	//frag_color = vec4(row,0,1,1);
	//frag_color = vec4(source_uv,1,1);
}