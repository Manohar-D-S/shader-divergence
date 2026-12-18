void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime;

    // Flame parameters
    float f = 0.0;
    float w = 0.0;
    float h = 0.0;

    // Calculate flame parameters
    f = sin(uv.y * 10.0 + t * 0.1);
    w = sin(uv.x * 10.0 + t * 0.2);
    h = sin(uv.x * 5.0 + uv.y * 5.0 + t * 0.3);

    // Calculate color
    vec3 col = vec3(0.0);

    // Main flame
    col += vec3(f * 0.5 + 0.5, 0.0, 0.0);

    // Wavy pattern
    col += vec3(w * 0.2 + 0.5, 0.0, 0.0);

    // Noise
    col += vec3(sin(uv.x * 100.0 + t * 0.1), sin(uv.y * 100.0 + t * 0.2), sin(uv.x * 50.0 + uv.y * 50.0 + t * 0.3));

    // Brightness
    col *= 1.0 + sin(t * 0.1);

    // Output
    fragColor = vec4(col, 1.0);
}