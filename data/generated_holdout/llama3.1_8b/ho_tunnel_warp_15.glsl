void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float time = iTime * 0.1;
    vec2 res = iResolution.xy;

    // Wormhole tunnel parameters
    float radius = 0.5;
    float speed = 2.0;
    float amplitude = 0.2;

    // Calculate wormhole tunnel coordinates
    float x = uv.x * res.x;
    float y = uv.y * res.y;
    float z = sin((x + time * speed) * 3.14) * radius + sin((y + time * speed) * 3.14) * radius;

    // Throbbing effect
    float t = sin(time * speed) * 0.5 + 0.5;
    z += sin((x + y + time * speed) * 3.14) * amplitude * t;

    // Color
    vec3 col = vec3(
        sin(z * 3.14) * 0.5 + 0.5,
        sin(z * 3.14 + 2.0) * 0.5 + 0.5,
        sin(z * 3.14 + 4.0) * 0.5 + 0.5
    );

    // Output
    fragColor = vec4(col, 1.0);
}