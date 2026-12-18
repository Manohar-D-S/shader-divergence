void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Circle parameters
    float centerX = 0.5;
    float centerY = 0.5;
    float radius = 0.3;
    float rippleSpeed = 0.1;

    // Distance from the center
    float dist = length(uv - vec2(centerX, centerY));

    // Ripple effect
    float ripple = sin(dist * radius - iTime * rippleSpeed) * 0.5 + 0.5;

    // Color based on ripple
    col = vec3(ripple, ripple * 0.5, ripple * 0.3);

    // Output to screen
    fragColor = vec4(col, 1.0);
}