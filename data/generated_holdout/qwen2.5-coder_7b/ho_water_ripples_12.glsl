void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 color = vec3(0.0);

    // Ripple parameters
    float rippleSpeed = 0.5;
    float rippleAmplitude = 0.1;

    // Calculate distance from the center
    float dist = length(uv - vec2(0.5));

    // Ripple effect
    for (float i = 0.0; i < 10.0; i++) {
        float t = iTime * rippleSpeed + i * 0.1;
        float ripple = sin(dist * 10.0 + t) * rippleAmplitude;
        color += vec3(0.0, 0.5, 1.0) * (1.0 - dist) * ripple;
    }

    // Add some ambient light
    color += vec3(0.1, 0.1, 0.1);

    // Output to screen
    fragColor = vec4(color, 1.0);
}