/*
!! DO NOT REMOVE !!
This code is from Chocapic13' shaders
Read the terms of modification and sharing before changing something below please !
!! DO NOT REMOVE !!
*/

/*
  Shared body of the lit gbuffer fragment programs (de-duplicated from the
  original six copies).  Variants are selected by macros defined in the
  wrapper files:

    FS_COLOR_ONLY         gbuffers_basic       vertex colour only, no alpha test
    FS_STATIC_DIFFTHRESH  gbuffers_textured    constant shadow bias, no diffuse term
    FS_ENTITY_COLOR       gbuffers_entities    hurt / creeper flash tint
    FS_RT02               gbuffers_hand        also writes the normal mask to RT2
    FS_TERRAIN            gbuffers_terrain     underwater FOV fix, alpha 0.01
*/

	const int shadowMapResolution = 1024; // [512 1024 2048 4096] shadow map resolution

#define SHADOW_MAP_BIAS 0.8

varying vec4 color;

varying vec2 texcoord;
varying vec4 ambientNdotL;
varying vec4 sunlightMat;

uniform mat4 gbufferProjection;
uniform mat4 gbufferProjectionInverse;
uniform mat4 gbufferModelViewInverse;
uniform mat4 gbufferModelView;
uniform mat4 shadowProjection;
uniform mat4 shadowModelView;

uniform sampler2D texture;
uniform sampler2DShadow shadow;

uniform vec3 sunPosition;
uniform vec3 moonPosition;
uniform vec3 upPosition;
uniform int fogMode;
#ifdef FS_TERRAIN
uniform int isEyeInWater;
#endif
uniform int worldTime;
uniform float wetness;
uniform float viewWidth;
uniform float viewHeight;
uniform float rainStrength;

uniform int heldBlockLightValue;
#ifndef FS_TERRAIN
uniform vec4 entityColor;

vec3 sunlight = sunlightMat.rgb;
float diffuse = ambientNdotL.a;
#endif
//////////////////////////////VOID MAIN//////////////////////////////
//////////////////////////////VOID MAIN//////////////////////////////
//////////////////////////////VOID MAIN//////////////////////////////
//////////////////////////////VOID MAIN//////////////////////////////
//////////////////////////////VOID MAIN//////////////////////////////

#ifndef GLINT_STRENGTH
#define GLINT_STRENGTH 0.5 // [0.0 0.1 0.2 0.3 0.4 0.5 0.6 0.7 0.8 0.9 1.0] enchantment glint strength (screen space)
#endif

void main() 
{

#ifdef FS_COLOR_ONLY
	vec4 albedo = color;
#else
#ifdef FS_TERRAIN
	vec4 albedo = texture2D(texture, texcoord);
#else
	vec4 albedo = texture2D(texture, texcoord.xy);
#endif
#endif

#ifdef FS_TERRAIN
#ifdef UNDERWATERFIX
	float mulfov = 1.0;
	if (isEyeInWater>0.1){
		float fov = atan(1./gbufferProjection[1][1]);
		float fovUnderWater = fov*0.85;
		mulfov = gbufferProjection[1][1]*tan(fovUnderWater); 
	}
#endif
#ifndef UNDERWATERFIX
	const float mulfov = 1.0;
#endif
#endif

#ifdef FS_RT02
	// Held items are cutout geometry: the transparent texels of a torch sprite
	// must be dropped, otherwise they get written as opaque black.
	if (albedo.a < 0.5) discard;
#endif

#ifndef FS_COLOR_ONLY
#ifdef FS_TERRAIN
	if (albedo.a > 0.01){ 
#else
	if (albedo.a > 0.1){ 
#endif
	albedo *= color;
#ifdef FS_ENTITY_COLOR
	albedo.rgb = mix(albedo.rgb,entityColor.rgb,entityColor.a);
#endif
#endif

	vec3 sunlight = sunlightMat.rgb;
	float diffuse = ambientNdotL.a;
	
	float shading = 1.0;
#ifndef FS_STATIC_DIFFTHRESH
	if (diffuse > 0.00001){
#endif
		vec4 fragposition = gbufferProjectionInverse*(vec4(gl_FragCoord.xy/vec2(viewWidth,viewHeight),gl_FragCoord.z,1.0)*2.0-1.0);
#ifdef FS_TERRAIN
		fragposition.xy *= mulfov;
#endif
		vec4 worldposition = gbufferModelViewInverse * fragposition;


	worldposition = shadowModelView * worldposition;
	worldposition = shadowProjection * worldposition;
	worldposition /= worldposition.w;
	vec2 pos = abs(worldposition.xy * 1.25);
	float distb = pow(pow(pos.x, 12.) + pow(pos.y, 12.), 1.0 / 12.0);
	float distortFactor = (1.0 - SHADOW_MAP_BIAS) + distb * SHADOW_MAP_BIAS;
	worldposition.xy *=  1.0/distortFactor/0.85;
	if (max(abs(worldposition.x),abs(worldposition.y)) < 1.0) {
#ifdef FS_STATIC_DIFFTHRESH
			float diffthresh = 0.0004;
#else
#ifdef FS_TERRAIN
			float diffthresh = sunlightMat.a > 0.9? 0.0004 : distortFactor*distortFactor*(0.008*tan(acos(max(diffuse,0.0))) + 0.001)*0.225;
#else
			float diffthresh = distortFactor*distortFactor*(0.008*tan(acos(max(diffuse,0.0))) + 0.001)*0.225;
#endif
#endif
			const float halfres = (0.25/shadowMapResolution);
			float offset = halfres;

			worldposition = worldposition * vec4(0.5,0.5,0.2,0.5) + vec4(0.5,0.5,0.5-diffthresh,0.5);
			shading = dot(vec4(shadow2D(shadow,vec3(worldposition.st + vec2(offset,offset), worldposition.z)).x,shadow2D(shadow,vec3(worldposition.st + vec2(-offset,offset), worldposition.z)).x,shadow2D(shadow,vec3(worldposition.st + vec2(offset,-offset), worldposition.z)).x,shadow2D(shadow,vec3(worldposition.st + vec2(-offset,-offset), worldposition.z)).x),vec4(0.25));

	}
#ifndef FS_STATIC_DIFFTHRESH
	}
#endif
#ifdef FS_STATIC_DIFFTHRESH
	albedo.rgb = ((sunlight*shading)*(2.15*0.63) + ambientNdotL.rgb*1.4*0.63)*pow(albedo.rgb,vec3(2.2));	//don't export to gamma 1/2.2 due to RGB11F format
#else
	albedo.rgb = ((sunlight*shading)*(diffuse*2.15*0.63) + ambientNdotL.rgb*1.4*0.63)*pow(albedo.rgb,vec3(2.2));	//don't export to gamma 1/2.2 due to RGB11F format
#endif

#ifndef FS_COLOR_ONLY
	}
#endif

#ifdef IRIS_INLINE_GLINT
	// Iris >= 26.3 draws the enchantment glint inline as a variant of this
	// program.  Add it after shading so it stays emissive.
	if (mc_hasGlint()) {
		// Exposure shaping: final multiplies everything by pow(eyeAdapt,0.88)*4.8
	// (~9x day, ~65x night).  This counter-gain is hand-tuned rather than
	// matching that curve exactly.
	float glintLuma = max(dot(ambientNdotL.rgb, vec3(0.299, 0.587, 0.114)), 0.007);
	float glintGain = 1.0 * pow(glintLuma, -1.0); //float glintGain = 8.98 * pow(glintLuma, -0.405);
	albedo.rgb += mc_sampleGlint() * (GLINT_STRENGTH / glintGain);
	}
#endif

	gl_FragData[0] = albedo;
#ifdef FS_RT02
	gl_FragData[1] = vec4(0.0,0.,0.,1.);
#endif
}
