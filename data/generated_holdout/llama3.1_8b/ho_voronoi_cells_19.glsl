void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset for animation
    float t = iTime * 0.1;

    // Worley noise parameters
    vec2 p = floor(uv * 10.0);
    vec2 f = fract(uv * 10.0);
    float r = 0.0;

    // Calculate distance to nearest point
    for (int i = -1; i <= 1; i++)
        for (int j = -1; j <= 1; j++)
        {
            vec2 q = p + vec2(i, j);
            float d = length(f - fract(q));
            r = max(r, d);
        }

    // Shift the noise pattern over time
    p += vec2(sin(t), cos(t));

    // Output the final color
    fragColor = vec4(vec3(r), 1.0);
}