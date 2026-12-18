// Burning Flame Column Shader
// By Qwen, based on Shadertoy's mainImage signature

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.y = 1.0 - uv.y; // Flip the Y-axis

    // Time-based animation
    float time = iTime * 0.5;

    // Flame height and intensity
    float height = sin(uv.x * 10.0 + time) * 0.5 + 0.5;
    float intensity = smoothstep(0.4, 0.6, height);

    // Color based on intensity
    vec3 color = vec3(1.0, 0.5, 0.0) * intensity;

    // Add flicker effect
    float flicker = sin(time * 10.0 + uv.x * 100.0) * 0.1 + 0.9;
    color *= flicker;

    // Output the final color
    fragColor = vec4(color, 1.0);
}