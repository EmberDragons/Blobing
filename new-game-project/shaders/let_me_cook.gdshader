// 2D Wind Sway for Grass & Foliage (Godot 4.3+, canvas_item) - MIT License
// Copyright (c) 2026 assetsmith
// Permission is hereby granted, free of charge, to any person obtaining a copy of this software
// and associated documentation files, to deal in the Software without restriction, including
// the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies.
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND.
shader_type canvas_item;

// --- base sway ---
uniform float sway_strength : hint_range(0.0, 64.0) = 2.5;   // pixels the top moves
uniform float sway_speed : hint_range(0.0, 10.0) = 1.6;
uniform float phase_scale : hint_range(0.0, 0.2) = 0.015;    // phase change per world pixel (desyncs neighbours)
uniform float wind_bias : hint_range(-1.0, 1.0) = 0.25;      // constant lean in the wind direction
uniform float stiffness : hint_range(0.5, 4.0) = 1.6;        // >1 = stiff base, bendy tip
uniform float pivot_y : hint_range(0.0, 1.0) = 0.5;          // UV.y that stays anchored (1 = bottom edge)

uniform float time_offset = 0.0;
uniform sampler2D noise;

varying float v_sway;

float anchor_weight(float uv_y) {
	return pow(clamp((pivot_y - uv_y) / max(pivot_y, 0.001), 0.0, 1.0), stiffness);
}
float anchor_weight_inversed(float uv_y) {
	return pow(clamp((-pivot_y + uv_y) / max(pivot_y, 0.001), 0.0, 1.0), stiffness);
}

void vertex() {
	vec2 world = (MODEL_MATRIX * vec4(VERTEX, 0.0, 1.0)).xy;
	float t = (TIME + time_offset) * sway_speed + world.x * phase_scale;
	float s = sin(t) * 0.9 + sin(t * 1.51 + 1.7) * 0.1 + texture(noise, (UV)*sin(t*0.1)*0.5).x*sin(t*0.1);
	s += wind_bias;
	v_sway = s;
	VERTEX.x += s * sway_strength * anchor_weight(UV.y);
	VERTEX.y += s * sway_strength * anchor_weight(UV.x);
	VERTEX.x += s * sway_strength * anchor_weight_inversed(UV.y);
	VERTEX.y += s * sway_strength * anchor_weight_inversed(UV.x);
}
