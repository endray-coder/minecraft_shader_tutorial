#version 120

uniform sampler2D texture;

varying vec2 texcoord;
varying vec4 glcolor;
#include "/settings.glsl"
void main() {
	vec4 color = texture2D(texture, texcoord) * glcolor;
	#if RED_SUN == 1
		if (color.a >= 1e-6){
			color.rgb = vec3(1.0,0.,0.);
		}
	#endif
/* DRAWBUFFERS:0 */
	gl_FragData[0] = color; //gcolor
}