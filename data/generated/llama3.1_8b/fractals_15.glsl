void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based animation
    float t = iTime * 0.1;

    // IFS parameters
    vec2 p = vec2(0.5, 0.5);
    vec2 s = vec2(0.5, 0.5);
    vec2 r = vec2(0.5, 0.5);
    float a = 0.5;
    float b = 0.5;

    // Kaleidoscope parameters
    float k = 4.0;
    float angle = 2.0 * 3.14159 * (t + floor(uv.x * k));

    // IFS iteration
    for (int i = 0; i < 10; i++) {
        // Calculate new position
        p = (p + s) / 2.0 + r * (p - s) * (p - s) * (p - s);

        // Apply rotation and scaling
        p = vec2(p.x * cos(angle) - p.y * sin(angle),
                 p.x * sin(angle) + p.y * cos(angle));
        p = p * 2.0 - 1.0;
    }

    // Color calculation
    float c = 0.0;
    for (int i = 0; i < 10; i++) {
        c += length(p);
        p = (p + s) / 2.0 + r * (p - s) * (p - s) * (p - s);
    }

    // Output color
    vec3 col = vec3(c, c, c);
    fragColor = vec4(col, 1.0);
}