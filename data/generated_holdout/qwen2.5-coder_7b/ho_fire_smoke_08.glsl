uniform vec2 iResolution; // resolution of the output image
uniform float iTime;      // elapsed time in seconds

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize pixel coordinates to [0, 1]
    vec2 uv = fragCoord / iResolution.xy;

    // Scale and offset UV coordinates to create a more interesting flame effect
    uv = (uv - 0.5) * 2.0;
    uv.x *= iResolution.x / iResolution.y;

    // Time-based noise to create flickering effect
    float noise = fract(sin(dot(uv, vec2(12.9898, 78.233))) * 43758.5453);
    float flicker = smoothstep(0.0, 0.1, noise);

    // Calculate the flame height
    float flameHeight = uv.y + flicker * 0.1;

    // Simple lighting model to simulate the flame
    vec3 flameColor = vec3(1.0, 0.5, 0.0);
    vec3 lightDirection = normalize(vec3(0.0, 1.0, 1.0));
    float lightIntensity = max(0.0, dot(vec3(0.0, 1.0, 0.0), lightDirection));

    // Calculate the final color
    vec3 color = flameColor * lightIntensity * flameHeight;

    // Apply a glow effect to the flame
    float glow = smoothstep(0.8, 0.9, uv.y);
    color += glow * vec3(1.0, 0.5, 0.0) * 2.0;

    // Clamp the color to [0, 1]
    color = clamp(color, 0.0, 1.0);

    // Output the final color
    fragColor = vec4(color, 1.0);
}