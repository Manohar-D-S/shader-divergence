void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based animation
    float t = iTime * 0.1;

    // Polygon parameters
    float numSides = 7.0;
    float radius = 0.5;
    float offset = 0.0;

    // Calculate polygon vertices
    float angle = 2.0 * 3.14159 * (uv.x + offset) / numSides;
    float r = radius * (1.0 + sin(angle + t));

    // Op-art pattern
    float pattern = 0.0;
    for (int i = 0; i < int(numSides); i++) {
        float a = 2.0 * 3.14159 * (uv.x + offset + i) / numSides;
        float ra = r * (1.0 + sin(a + t));
        pattern += step(ra, length(uv - vec2(cos(a), sin(a))));
    }

    // Color
    vec3 col = vec3(pattern);

    // Output
    fragColor = vec4(col, 1.0);
}