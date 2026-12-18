void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Cell size
    float cellSize = 0.1;

    // Calculate cell coordinates
    vec2 cellUV = floor(uv / cellSize);

    // Calculate distance to nearest cell
    float dist = 1.0;
    for (int i = -1; i <= 1; i++)
    for (int j = -1; j <= 1; j++)
    {
        vec2 cellUV2 = cellUV + vec2(i, j);
        vec2 cellUV2f = fract(cellUV2);
        float d = length(cellUV2f);
        dist = min(dist, d);
    }

    // Calculate noise value
    float noise = 1.0 - smoothstep(0.0, 0.5, dist);

    // Animate cells
    noise += sin((cellUV.x + t) * 10.0) * 0.1;
    noise += sin((cellUV.y + t) * 10.0) * 0.1;

    // Output
    fragColor = vec4(vec3(noise), 1.0);
}