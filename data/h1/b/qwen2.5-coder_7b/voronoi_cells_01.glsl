void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord / iResolution.xy;

    // Time-based cellular noise parameters
    float time = iTime * 0.5;
    vec2 scale = vec2(10.0, 10.0);

    // Cellular noise calculation
    vec2 p = uv * scale;
    vec2 i = floor(p);
    vec2 f = fract(p);

    vec2 d = vec2(1.0);
    for (int j = -1; j <= 1; j++)
    {
        for (int k = -1; k <= 1; k++)
        {
            vec2 neighbor = vec2(j, k);
            vec2 offset = neighbor + fract(sin(mod(dot(i + neighbor, vec2(12.9898, 78.233)), 6.28318530718)) * 43758.5453);
            vec2 dist = f - offset;
            dist = abs(dist) - 0.5;
            float distLength = length(dist);
            if (distLength < d.x)
            {
                d = dist;
            }
        }
    }

    // Calculate the final color
    vec3 color = vec3(0.0);
    color += 0.5 + 0.5 * sin(time + d.x * 100.0);
    color = clamp(color, 0.0, 1.0);

    // Glow effect
    float glow = 1.0 - smoothstep(0.0, 0.1, d.x);
    color *= glow;

    // Output the final color
    fragColor = vec4(color, 1.0);
}