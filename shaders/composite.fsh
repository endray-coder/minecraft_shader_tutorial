#version 120

#define DRAW_SHADOW_MAP gcolor //Configures which buffer to draw to the screen [gcolor shadowcolor0 shadowtex0 shadowtex1]

uniform float frameTimeCounter;
uniform sampler2D gcolor;
uniform sampler2D shadowcolor0;
uniform sampler2D shadowtex0;
uniform sampler2D shadowtex1;

varying vec2 texcoord;

#define BLUE_AMOUNT .0//[.0 .2 .4 .6 .8 1.]
#define GREEN_AMOUNT .0//[.0 .2 .4 .6 .8 1.]
#define GRAY_AMOUNT .0//[.0 .2 .4 .6 .8 1.]
vec3 make_green(in vec3 color,in float amount){
	color = mix (color,vec3(.0,1.,.0),amount);
	return color;
}
vec3 make_gray(in vec3 color,in float amount){
	float average_color = (color.r+color.g+color.b)/3.0;
	color = mix (color,vec3(average_color),amount);
	return color;
}
void main() {
	vec3 color = texture2D(DRAW_SHADOW_MAP, texcoord).rgb;
	color = make_green(color,GREEN_AMOUNT);
	color = make_gray(color,GRAY_AMOUNT);

/* DRAWBUFFERS:0 */
	gl_FragData[0] = vec4(color, 1.0); //gcolor
}