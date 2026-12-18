void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Tiling and rotation parameters
    float tileCount = 10.0;
    float rotationSpeed = 0.5;
    float rotation = sin(iTime * rotationSpeed) * 0.5 + 0.5;

    // Rotate UV coordinates
    uv -= 0.5;
    uv.x *= rotation;
    uv += 0.5;

    // Tile the UV coordinates
    uv *= tileCount;
    uv = fract(uv);

    // Create a geometric pattern
    float pattern = step(0.5, uv.x) * step(0.5, uv.y) + step(0.5, 1.0 - uv.x) * step(0.5, 1.0 - uv.y);

    // Color the pattern
    col = vec3(pattern);

    // Output to screen
    fragColor = vec4(col, 1.0);
}