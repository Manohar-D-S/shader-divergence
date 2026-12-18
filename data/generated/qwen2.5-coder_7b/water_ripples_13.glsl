void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 color = vec3(0.0);

    // Caustic effect parameters
    float time = iTime * 0.5;
    float scale = 10.0;
    float intensity = 0.5;

    // Calculate caustic effect
    for (int i = 0; i < 10; i++)
    {
        float angle = float(i) * 2.0 * 3.14159 / 10.0;
        float offset = sin(time + angle) * 0.1;
        vec2 causticUV = uv + vec2(cos(angle) * offset, sin(angle) * offset) * scale;
        color += sin(causticUV.x * 10.0 + causticUV.y * 10.0) * intensity;
    }

    // Normalize and output the color
    color = clamp(color / 10.0, 0.0, 1.0);
    fragColor = vec4(color, 1.0);
}