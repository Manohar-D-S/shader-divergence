void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Sine wave plasma effect
    float time = iTime * 0.5;
    float scale = 10.0;
    float freq = 10.0;

    // Calculate sine wave values
    float sineX = sin(uv.x * scale + time * freq);
    float sineY = sin(uv.y * scale + time * freq);

    // Combine sine values to create plasma effect
    col.r = abs(sineX * sineY);
    col.g = abs(sineX * sineY * 0.7);
    col.b = abs(sineX * sineY * 0.5);

    // Saturate color values
    col = clamp(col, 0.0, 1.0);

    // Output color
    fragColor = vec4(col, 1.0);
}