void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset
    float t = iTime * 0.1;

    // Spiral parameters
    float a = 10.0;
    float b = 0.5;
    float c = 0.2;

    // Calculate spiral coordinates
    vec2 spiral = vec2(
        a * cos(b * t + c * uv.x),
        a * sin(b * t + c * uv.x)
    );

    // Calculate color
    vec3 col = vec3(
        sin(spiral.x + t),
        sin(spiral.y + t),
        sin(spiral.x + t + 1.0)
    );

    // Add some noise to the color
    col += 0.1 * sin(spiral.x + t + 0.1) * sin(spiral.y + t + 0.1);

    // Output the final color
    fragColor = vec4(col, 1.0);
}