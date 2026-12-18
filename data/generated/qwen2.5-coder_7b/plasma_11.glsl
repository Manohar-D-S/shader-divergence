out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime; // Time in seconds
uniform vec2 iResolution; // Resolution of the output image

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize coordinates to [-1, 1]
    vec2 uv = fragCoord / iResolution * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y; // Correct aspect ratio

    // Time-based parameters
    float t = iTime * 0.5; // Adjust speed of the plasma field

    // Plasma field calculation
    vec3 color = vec3(0.0);
    float scale = 10.0;
    float intensity = 0.5;

    for (int i = 0; i < 3; i++) {
        float angle = float(i) * 2.09439510239; // 120 degrees in radians
        vec2 offset = vec2(cos(angle), sin(angle)) * scale;
        vec2 pos = uv + offset;
        float dist = length(pos);
        float noise = sin(dist * 10.0 + t) * 0.5 + 0.5;
        color += vec3(noise) * intensity;
    }

    // Normalize color and apply neon glow
    color = clamp(color, 0.0, 1.0);
    color = mix(color, vec3(1.0), color * 0.5); // Neon glow effect

    fragColor = vec4(color, 1.0);
}