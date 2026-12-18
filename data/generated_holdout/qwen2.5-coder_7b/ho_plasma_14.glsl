void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based parameters
    float t = iTime * 0.5;

    // Spiral effect
    float angle = atan(uv.y - 0.5, uv.x - 0.5);
    float radius = length(uv - vec2(0.5, 0.5));
    float spiral = angle * radius * 10.0;

    // Plasma effect
    float plasma = sin(spiral + t) * 0.5 + 0.5;

    // Rainbow color palette
    vec3 rainbow = vec3(
        sin(plasma * 2.0 + 0.0),
        sin(plasma * 2.0 + 2.0),
        sin(plasma * 2.0 + 4.0)
    );

    // Output the color
    fragColor = vec4(rainbow, 1.0);
}