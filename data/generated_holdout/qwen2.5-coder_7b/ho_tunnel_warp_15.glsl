void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Throbbing effect
    float time = iTime * 0.5;
    float scale = 1.0 + sin(time) * 0.1;

    // Wormhole tunnel effect
    float angle = atan(uv.x, uv.y);
    float radius = length(uv);
    float distortedRadius = radius * scale;

    // Map the distorted radius back to the 0-1 range
    uv = vec2(cos(angle) * distortedRadius, sin(angle) * distortedRadius) / iResolution.xy;

    // Color based on the distorted coordinates
    col = vec3(0.5 + 0.5 * sin(uv.x * 100.0 + time), 0.5 + 0.5 * cos(uv.y * 100.0 + time), 0.5 + 0.5 * sin(uv.x * 100.0 + uv.y * 100.0 + time));

    // Output to screen
    fragColor = vec4(col, 1.0);
}