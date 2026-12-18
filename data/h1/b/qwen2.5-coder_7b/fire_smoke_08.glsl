uniform float iTime; // Time in seconds
uniform vec2 iResolution; // Resolution of the screen

// Simple noise function
float noise(vec2 p) {
    return fract(sin(mod(dot(p, vec2(12.9898, 78.233)), 6.28318530718)) * 43758.5453);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.y = 1.0 - uv.y; // Flip the Y coordinate

    // Time-based flickering effect
    float flicker = noise(vec2(iTime * 0.1, uv.x * 10.0)) * 0.5 + 0.5;

    // Color of the campfire
    vec3 color = vec3(1.0, 0.6, 0.2) * flicker;

    // Add some glow around the edges
    float glow = smoothstep(0.9, 1.0, length(uv - vec2(0.5, 0.5)));
    color += vec3(1.0, 0.8, 0.4) * glow * 0.5;

    fragColor = vec4(color, 1.0);
}