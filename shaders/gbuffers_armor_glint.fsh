#version 120

/*
!! DO NOT REMOVE !!
This code is from Chocapic13' shaders
Read the terms of modification and sharing before changing something below please !
!! DO NOT REMOVE !!
*/

/*
  Enchantment glint - classic path (Iris <= 26.2 and OptiFine).

  Same treatment as the 26.3 inline path: divide by the estimated automatic
  exposure gain so the glint is not blown out at night.
*/

varying vec2 texcoord;
varying vec4 color;
varying float glintLevel;

uniform sampler2D texture;

#ifndef GLINT_STRENGTH
#define GLINT_STRENGTH 0.5 // [0.0 0.1 0.2 0.3 0.4 0.5 0.6 0.7 0.8 0.9 1.0] enchantment glint strength (screen space)
#endif

/* DRAWBUFFERS:0 */
void main() {
	vec4 glint = texture2D(texture, texcoord) * color;

	// exposure shaping, identical constants to the inline path
	float glintGain = 1.0 * pow(max(glintLevel, 0.007), -0.8);

	gl_FragData[0] = vec4(glint.rgb * (GLINT_STRENGTH / glintGain), 1.0);
}
