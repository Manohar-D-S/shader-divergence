void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Ripple parameters
    float rippleSpeed = 0.5;
    float rippleAmplitude = 0.1;
    float rippleFrequency = 10.0;

    // Calculate distance from the center
    float dist = length(uv - vec2(0.5));

    // Calculate ripple effect
    float ripple = rippleAmplitude * sin(rippleFrequency * dist * iTime + rippleSpeed * iTime);

    // Add ripple to the distance
    dist += ripple;

    // Calculate final color
    col = vec3(0.0, 0.0, 1.0) * (1.0 - dist) * 2.0;

    // Output to screen
    fragColor = vec4(col, 1.0);
}