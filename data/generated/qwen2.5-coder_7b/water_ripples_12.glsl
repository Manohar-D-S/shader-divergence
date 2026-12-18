void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Number of ripples
    int numRipples = 10;

    // Animation speed
    float speed = 0.5;

    // Calculate the distance from the center
    float dist = length(uv - vec2(0.5));

    // Generate concentric ripples
    for (int i = 0; i < numRipples; i++) {
        float rippleDist = dist - (float(i) / numRipples) * speed * iTime;
        float rippleIntensity = smoothstep(0.0, 0.1, rippleDist);
        col += vec3(rippleIntensity);
    }

    // Normalize the color
    col = clamp(col, 0.0, 1.0);

    // Output to screen
    fragColor = vec4(col, 1.0);
}