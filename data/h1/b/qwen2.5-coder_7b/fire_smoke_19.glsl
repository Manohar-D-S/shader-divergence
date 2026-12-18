// Shadertoy - A place to post your shader code
// https://www.shadertoy.com/

// iTime: the elapsed time in seconds since the shader started.
// iResolution: the viewport resolution (width, height, and pixel aspect ratio).

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;

    // Noise function to create smoke effect
    vec2 noiseUV = uv * 10.0 + time;
    float noise = fract(sin(mod(dot(noiseUV, vec2(12.9898, 78.233)), 6.28318530718)) * 43758.5453);

    // Color of the ember
    vec3 emberColor = vec3(1.0, 0.5, 0.0);
    float emberIntensity = smoothstep(0.0, 0.1, length(uv)) * noise * 2.0;

    // Combine ember color with smoke
    vec3 finalColor = emberColor * emberIntensity + vec3(0.0, 0.0, 0.0) * (1.0 - emberIntensity);

    // Add glow effect
    float glow = smoothstep(0.0, 0.1, length(uv)) * noise * 10.0;
    finalColor += vec3(1.0, 1.0, 1.0) * glow;

    // Output the final color
    fragColor = vec4(finalColor, 1.0);
}