// Shadertoy Inputs
uniform float iTime;       // Time in seconds since shader start
uniform vec2  iResolution; // Resolution of the output image

// Helper functions
float hash(vec2 p) {
    return fract(sin(mod(dot(p, vec2(12.9898, 78.233)), 6.28318530718)) * 43758.5453);
}

float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    return mix(mix(hash(i + vec2(0.0, 0.0)), hash(i + vec2(1.0, 0.0)), f.x),
               mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), f.x), f.y);
}

// Main function
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;

    vec3 color = vec3(0.0);
    float density = 0.0;

    for (int i = 0; i < 16; i++) {
        float scale = 1.0 + float(i) * 0.1;
        float n = noise(uv * scale + time * 0.5);
        float dist = length(uv * scale) - n * 0.5;
        density += smoothstep(0.0, 0.1, dist);
    }

    density = smoothstep(0.0, 0.1, density);
    color = vec3(0.9, 0.8, 0.7) * density;

    fragColor = vec4(color, 1.0);
}