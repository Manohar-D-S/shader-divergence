void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Plasma parameters
    float freq = 10.0;
    float amp = 0.5;
    float speed = 0.1;

    // Calculate plasma color
    float c = sin((uv.x + t * speed) * freq) * amp;
    vec3 col = vec3(c, c, c);

    // Dim the plasma
    col *= 0.5;

    // Output the final color
    fragColor = vec4(col, 1.0);
}