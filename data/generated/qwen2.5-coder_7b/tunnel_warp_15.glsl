void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Pulsing effect
    float time = iTime * 0.5;
    float scale = 0.5 + 0.5 * sin(time);
    float dist = length(uv - 0.5);
    float pulse = sin(dist * 10.0 - time) * 0.5 + 0.5;

    // Wormhole effect
    float angle = atan(uv.y - 0.5, uv.x - 0.5);
    float radius = length(uv - 0.5);
    float wormhole = sin(angle * 10.0 - time) * 0.5 + 0.5;
    float warp = radius * wormhole * scale;

    // Combine effects
    col = vec3(pulse, warp, 0.0);

    // Output to screen
    fragColor = vec4(col, 1.0);
}