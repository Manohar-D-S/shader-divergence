// GLSL Hyperspace Warp Tunnel Shader

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Input variables
    vec2 uv = fragCoord.xy / iResolution.xy;
    float time = iTime * 0.5; // Adjust the speed of the warp

    // Warp effect parameters
    float warpStrength = 0.1;
    float warpFrequency = 10.0;

    // Calculate the warp
    vec2 warp = vec2(
        sin(uv.x * warpFrequency + time) * warpStrength,
        cos(uv.y * warpFrequency + time) * warpStrength
    );

    // Apply the warp
    vec2 finalUv = uv + warp;

    // Clamp the final UV coordinates to avoid out-of-bounds access
    finalUv = clamp(finalUv, 0.0, 1.0);

    // Color calculation
    vec3 color = vec3(0.0);

    // Gradient effect
    float gradient = smoothstep(0.0, 1.0, finalUv.y);
    color = mix(vec3(0.0, 0.0, 1.0), vec3(1.0, 0.0, 0.0), gradient);

    // Output the final color
    fragColor = vec4(color, 1.0);
}