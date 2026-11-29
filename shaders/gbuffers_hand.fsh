#version 120

/*
!! DO NOT REMOVE !!
This code is from Chocapic13' shaders
Read the terms of modification and sharing before changing something below please !
!! DO NOT REMOVE !!
*/

/* Shared implementation: see /lib/gbuffer_fs.glsl */
#define FS_RT02
#define GLINT_STRENGTH 0.5 // [0.0 0.1 0.2 0.3 0.4 0.5 0.6 0.7 0.8 0.9 1.0] enchantment glint strength (screen space)
/* DRAWBUFFERS:02 */
#include "/lib/gbuffer_fs.glsl"
