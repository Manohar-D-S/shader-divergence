void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Swirling effect
    float angle = atan(uv.y - 0.5, uv.x - 0.5);
    float radius = length(uv - vec2(0.5));
    float swirl = sin(iTime * 2.0 + angle * 10.0) * 0.5 + 0.5;
    uv = uv * swirl + vec2(0.5);

    // Rainbow color palette
    float t = fract(radius * 10.0 + iTime * 2.0);
    col.r = smoothstep(0.0, 0.33, t);
    col.g = smoothstep(0.33, 0.66, t);
    col.b = smoothstep(0.66, 1.0, t);

    // Output to screen
    fragColor = vec4(col, 1.0);
}