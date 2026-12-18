void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Pulsing effect
    float time = iTime * 0.5;
    float scale = 0.5 + 0.5 * sin(time);

    // Wormhole effect
    float angle = atan(uv.y - 0.5, uv.x - 0.5);
    float radius = length(uv - vec2(0.5, 0.5));
    float dist = radius * scale;

    // Color based on distance and angle
    col = vec3(0.5 + 0.5 * sin(angle * 10.0 + dist * 10.0), 
               0.5 + 0.5 * cos(angle * 10.0 + dist * 10.0), 
               0.5 + 0.5 * sin(angle * 10.0 + dist * 10.0 + 2.0));

    // Saturate the color
    col = clamp(col, 0.0, 1.0);

    // Output to screen
    fragColor = vec4(col, 1.0);
}