#version 120

/*
!! DO NOT REMOVE !!
This code is from Chocapic13' shaders
Read the terms of modification and sharing before changing something below please !
!! DO NOT REMOVE !!
*/

/* Shared implementation: see /lib/gbuffer_fs.glsl */
//#define UNDERWATERFIX //fixes shadows and other stuff underwater
#define FS_TERRAIN
/* DRAWBUFFERS:0 */
#include "/lib/gbuffer_fs.glsl"
