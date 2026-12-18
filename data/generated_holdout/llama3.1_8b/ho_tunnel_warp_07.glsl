void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time variable
    float time = iTime * 0.1;

    // Wormhole tunnel parameters
    float radius = 0.5;
    float frequency = 10.0;
    float amplitude = 0.2;

    // Calculate wormhole tunnel coordinates
    float x = uv.x * 2.0 - 1.0;
    float y = uv.y * 2.0 - 1.0;
    float r = length(vec2(x, y));
    float theta = atan(y, x);

    // Throbbing effect
    float t = sin(time + theta * frequency);
    t = (t + 1.0) * 0.5; // Map to 0..1 range

    // Color calculation
    vec3 col = vec3(
        0.5 + 0.5 * sin(r * frequency + time),
        0.5 + 0.5 * sin(r * frequency + time + 3.14159),
        0.5 + 0.5 * sin(r * frequency + time + 6.28318)
    );

    // Add throbbing effect to color
    col *= 1.0 + t * amplitude;

    // Output color
    fragColor = vec4(col, 1.0);
}