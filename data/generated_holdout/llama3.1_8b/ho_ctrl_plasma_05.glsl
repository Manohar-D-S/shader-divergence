void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float time = iTime * 0.1;
    vec2 res = iResolution.xy;

    // Calculate frequency and amplitude
    float freq = 10.0 + sin(time + uv.x * 10.0) * 2.0;
    float amp = 0.5 + sin(time + uv.y * 10.0) * 0.5;

    // Calculate color
    vec3 col = vec3(
        sin(freq * uv.x + time) * amp,
        sin(freq * uv.y + time) * amp,
        sin(freq * (uv.x + uv.y) + time) * amp
    );

    // Add some noise to the color
    col += 0.1 * sin(freq * (uv.x + uv.y * 2.0) + time) * amp;

    // Output the final color
    fragColor = vec4(col, 1.0);
}