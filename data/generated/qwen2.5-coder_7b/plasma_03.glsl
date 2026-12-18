void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Plasma effect parameters
    float speed = 0.05;
    float scale = 10.0;
    float offset = 0.0;

    // Compute plasma effect
    for (int i = 0; i < 10; i++)
    {
        float t = iTime * speed + offset + float(i) * 0.1;
        float f = sin(uv.x * scale + t) * cos(uv.y * scale + t);
        col += vec3(f) * 0.1;
    }

    // Normalize and adjust color
    col = clamp(col, 0.0, 1.0);
    col = mix(col, vec3(0.0, 0.5, 1.0), 0.5); // Add a neon effect

    // Output the final color
    fragColor = vec4(col, 1.0);
}