#version 120

/*
!! DO NOT REMOVE !!
This code is from Chocapic13' shaders
Read the terms of modification and sharing before changing something below please !
!! DO NOT REMOVE !!
*/

/*
  Enchantment glint - classic path (Iris <= 26.2 and OptiFine).

  The standalone glint program has no per-vertex lighting of its own, so the
  whole ambient formula of the pack is duplicated here.  This way "glintLevel"
  is the same ambientNdotL luminance the 26.3 inline path sees: it reacts to
  sky light, torch light, rain, sun height and time of day alike.
*/

varying vec2 texcoord;
varying vec4 color;
varying float glintLevel;

uniform vec3 sunPosition;
uniform vec3 upPosition;
uniform int worldTime;
uniform float rainStrength;

const vec3 ToD[7] = vec3[7](  vec3(0.58597,0.16,0.005),
								vec3(0.58597,0.31,0.08),
								vec3(0.58597,0.45,0.16),
								vec3(0.58597,0.5,0.35),
								vec3(0.58597,0.5,0.36),
								vec3(0.58597,0.5,0.37),
								vec3(0.58597,0.5,0.38));

void main() {
	texcoord = (gl_TextureMatrix[0] * gl_MultiTexCoord0).xy;
	color = gl_Color;

	vec2 lmcoord = (gl_TextureMatrix[1] * gl_MultiTexCoord1).xy;
	vec3 normal = normalize(gl_NormalMatrix * gl_Normal);

	// sun colour from the 7-entry table
	float hour = max(mod(worldTime/1000.0+2.0,24.0)-2.0,0.0);
	float cmpH = max(-abs(floor(hour)-6.0)+6.0,0.0);
	float cmpH1 = max(-abs(floor(hour)-5.0)+6.0,0.0);
	vec3 sunlight = mix(ToD[int(cmpH)], ToD[int(cmpH1)], fract(hour));
	const vec3 rainC = vec3(0.01,0.01,0.01);
	sunlight = mix(sunlight, rainC*sunlight, rainStrength);

	// lightmap
	float skyL = lmcoord.t*1.03225806452-0.5/16.0*1.03225806452;
	float torch_lightmap = 16.0-min(15.,(lmcoord.s-0.5/16.)*16.*16./15);
	float fallof1 = clamp(1.0 - pow(torch_lightmap/16.0,4.0),0.0,1.0);
	torch_lightmap = fallof1*fallof1/(torch_lightmap*torch_lightmap+1.0);
	const vec3 moonlight = vec3(0.5, 0.9, 1.4) * 0.002;

	vec3 sunVec = normalize(sunPosition);
	vec3 upVec = normalize(upPosition);

	vec2 visibility = vec2(dot(sunVec,upVec),dot(-sunVec,upVec));

	float NdotL = dot(normal,normalize(sunPosition));
	float NdotU = dot(normal,upVec);

	vec2 trCalc = min(abs(worldTime-vec2(23250.0,12700.0)),750.0);
	float tr = clamp(min(trCalc.x,trCalc.y)/375.0-1.0,0.0,1.0);
	visibility = clamp(visibility/0.15+1.0,0.0,1.0);
	visibility *= visibility;
	visibility *= visibility;

	float SkyL2 = skyL*skyL;
	float skyc2 = mix(1.0,SkyL2,skyL);

	vec4 bounced = vec4(NdotL,NdotL,NdotL,NdotU) * vec4(-0.14*skyL*skyL,0.33,0.7,0.1) + vec4(0.6,0.66,0.7,0.25);
	bounced *= vec4(skyc2,skyc2,visibility.x-tr*visibility.x,0.8);

	vec3 sun_ambient = bounced.w * (vec3(0.1, 0.5, 1.1)*2.4+rainStrength*2.3*vec3(0.05,-0.33,-0.9))+ 1.6*sunlight*(sqrt(bounced.w)*bounced.x*2.4 + bounced.z)*(1.0-rainStrength*0.99);
	vec3 moon_ambient = (moonlight*0.7 + moonlight*bounced.y)*(4.0-rainStrength*0.95*4.0);

	vec3 amb1 = (sun_ambient*visibility.x + moon_ambient*visibility.y)*SkyL2*(0.03*0.65+tr*0.17*0.65);
	vec3 ambient = amb1 + vec3(1.0,0.42,0.045)*torch_lightmap*0.66 + 0.002*min(skyL+6/16.,9/16.)*normalize(amb1+0.0001);

	glintLevel = max(dot(ambient, vec3(0.299, 0.587, 0.114)), 0.007);

	gl_Position = ftransform();
}
