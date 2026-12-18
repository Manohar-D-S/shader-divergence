void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 color = vec3(0.0);

    // Center of the screen
    vec2 center = vec2(0.5);

    // Distance from the center
    float dist = length(uv - center);

    // Time varying wave effect
    float wave = sin(dist * 10.0 - iTime * 2.0) * 0.5 + 0.5;

    // Ripple effect
    color = vec3(wave, wave, wave);

    // Slightly darken the edges
    color *= smoothstep(0.0, 0.1, dist);

    // Output to screen
    fragColor = vec4(color, 1.0);
}