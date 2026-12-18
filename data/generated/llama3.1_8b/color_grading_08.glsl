// Main shader for procedural gradient with tone mapping and vignette

// Input variables
uniform vec2 iResolution; // Resolution of the current screen
uniform float iTime; // Time in seconds

// Main function
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Convert screen coordinates to normalized coordinates
    vec2 uv = fragCoord / iResolution.xy;

    // Calculate gradient values
    float gradient = sin(iTime * 10.0 + uv.x * 10.0) * 0.5 + 0.5;

    // Apply tone mapping
    float toneMapped = pow(gradient, 1.0 / 2.2);

    // Apply vignette
    float vignette = 1.0 - length(uv - 0.5) * 2.0;
    vignette = smoothstep(0.0, 0.1, vignette);

    // Combine gradient, tone mapping, and vignette
    float finalColor = toneMapped * vignette;

    // Output final color
    fragColor = vec4(finalColor, 1.0);
}