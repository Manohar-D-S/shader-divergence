out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

// Simple Perlin noise function
float noise(vec2 p) {
    return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    uv.y = 1.0 - uv.y; // Flip Y-axis

    // Time-based offset to create animation
    float timeOffset = iTime * 0.5;

    // Scale and position the flame
    uv.x = uv.x * 2.0 - 1.0;
    uv.y = uv.y * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    // Add some noise to create a flickering effect
    uv.y += noise(uv * 10.0 + timeOffset) * 0.1;

    // Calculate the flame height
    float flameHeight = smoothstep(-0.5, 0.5, uv.y);

    // Calculate the flame color
    vec3 flameColor = vec3(1.0, 0.5, 0.0);
    flameColor *= smoothstep(0.0, 0.5, uv.y);
    flameColor *= smoothstep(0.5, 1.0, uv.y * 2.0 - 1.0);

    // Add some glow around the flame
    float glow = smoothstep(0.4, 0.5, abs(uv.y));
    flameColor += glow * vec3(1.0, 0.8, 0.4);

    // Set the final color
    fragColor = vec4(flameColor, 1.0);
}