void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset for animation
    float t = iTime * 0.1;

    // Fractal noise parameters
    float octaves = 6.0;
    float lacunarity = 2.0;
    float gain = 0.5;

    // Calculate fractal noise
    float noise = 0.0;
    for (int i = 0; i < int(octaves); i++)
    {
        noise += fractalNoise(uv * 10.0 + vec2(sin(t + i * 0.1), cos(t + i * 0.1)), i + 1.0);
        noise *= gain;
        noise = noise * 0.5 + 0.5;
    }

    // Cloud layering
    float cloud = 0.0;
    for (int i = 0; i < int(octaves); i++)
    {
        cloud += fractalNoise(uv * 10.0 + vec2(sin(t + i * 0.1), cos(t + i * 0.1)), i + 1.0);
        cloud *= gain;
        cloud = cloud * 0.5 + 0.5;
    }

    // Color the clouds
    vec3 col = vec3(0.0);
    if (cloud > 0.5)
    {
        col = vec3(1.0, 1.0, 1.0);
    }
    else
    {
        col = vec3(0.5, 0.5, 0.5);
    }

    // Output the final color
    fragColor = vec4(col, 1.0);
}

// Fractal noise function
float fractalNoise(vec2 st, float oct)
{
    float freq = 1.0;
    float amp = 1.0;
    float sum = 0.0;
    for (int i = 0; i < int(oct); i++)
    {
        sum += snoise(st * freq) * amp;
        freq *= 2.0;
        amp *= 0.5;
    }
    return sum;
}

// Simple noise function
float snoise(vec2 st)
{
    vec2 i = floor(st);
    vec2 f = fract(st);
    f = f * f * (3.0 - 2.0 * f);

    float a = lerp(dot(i, i), dot(i, vec2(i.x + 1.0, i.y + 1.0)), f.x);
    float b = lerp(dot(i + vec2(1.0, 0.0), i + vec2(1.0, 0.0)), dot(i + vec2(1.0, 0.0), vec2(i.x + 2.0, i.y + 1.0)), f.x);

    return lerp(a, b, f.y);
}