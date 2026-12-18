// Marbled, domain-warped cloud noise shader

// Input parameters
uniform vec2 iResolution;
uniform float iTime;

// Noise functions
float rand(vec2 n) { return fract(sin(dot(n, vec2(12.9898, 4.1414))) * 43758.5453); }
float noise(vec2 p) { return 0.5 * (rand(p) + 1.0); }

// Cloud noise function
float cloudNoise(vec2 p, float scale) {
    vec2 ip = floor(p);
    vec2 fp = fract(p);
    float d = length(p - ip);
    float n = noise(ip);
    float f = noise(ip + vec2(34.0, 9.0));
    return mix(n, f, smoothstep(0.0, 1.0, d * scale));
}

// Domain-warping function
vec2 warp(vec2 p) {
    return p + vec2(sin(iTime * 0.1), cos(iTime * 0.1)) * 0.1;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize fragment coordinates
    vec2 uv = fragCoord / iResolution.xy;

    // Warp coordinates
    vec2 p = warp(uv);

    // Calculate cloud noise
    float cloud = cloudNoise(p, 0.1);

    // Marbled effect
    vec2 m = vec2(sin(iTime * 0.01), cos(iTime * 0.01)) * 0.1;
    float marble = sin(dot(p, m)) * 0.5 + 0.5;

    // Combine cloud and marble noise
    float noise = mix(cloud, marble, 0.5);

    // Output color
    fragColor = vec4(vec3(noise), 1.0);
}