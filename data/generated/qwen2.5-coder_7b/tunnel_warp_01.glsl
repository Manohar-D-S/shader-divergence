void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Distortion factor
    float dist = 0.0;

    // Warp effect
    for (int i = 0; i < 10; i++)
    {
        float angle = iTime * 0.1 + float(i) * 0.1;
        float radius = 0.5 + 0.2 * sin(angle + uv.x * 10.0 + uv.y * 10.0);
        dist += sin(uv.x * radius + uv.y * radius + angle) * 0.05;
    }

    // Apply distortion to UV coordinates
    uv += dist * vec2(cos(iTime), sin(iTime));

    // Sample color from the distorted UV coordinates
    col = vec3(0.5 + 0.5 * sin(uv.x * 10.0 + uv.y * 10.0 + iTime));

    // Output the final color
    fragColor = vec4(col, 1.0);
}