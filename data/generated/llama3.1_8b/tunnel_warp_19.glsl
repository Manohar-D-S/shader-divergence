void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time variable
    float t = iTime;

    // Wormhole parameters
    float radius = 0.4;
    float speed = 2.0;
    float amplitude = 0.5;

    // Calculate distance from center
    float d = length(uv - 0.5);

    // Calculate pulsing effect
    float pulse = sin((d * speed + t) * 10.0);

    // Calculate color
    vec3 col = vec3(
        sin((d * speed + t) * 5.0 + pulse * amplitude),
        sin((d * speed + t) * 7.0 + pulse * amplitude),
        sin((d * speed + t) * 3.0 + pulse * amplitude)
    );

    // Add some noise to the color
    col += 0.1 * sin((d * speed + t) * 20.0);

    // Output the final color
    fragColor = vec4(col, 1.0);
}