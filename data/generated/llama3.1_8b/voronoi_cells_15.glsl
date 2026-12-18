void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float time = iTime;
    vec2 res = iResolution.xy;

    // Cell size and spacing
    float cellSize = 0.1;
    float cellSpacing = 0.5;

    // Calculate cell coordinates
    vec2 cellUV = floor(uv * (1.0 / cellSpacing));

    // Calculate cell position and size
    vec2 cellPos = cellUV * cellSpacing;
    vec2 cellSizeVec = vec2(cellSize, cellSize);

    // Calculate distance to nearest cell
    float dist = length((uv - cellPos) / cellSizeVec);

    // Calculate Worley noise
    float noise = 0.0;
    for (int i = -1; i <= 1; i++) {
        for (int j = -1; j <= 1; j++) {
            vec2 cellUVOffset = cellUV + vec2(i, j);
            vec2 cellPosOffset = cellPos + vec2(i, j) * cellSpacing;
            float distOffset = length((uv - cellPosOffset) / cellSizeVec);
            noise += step(distOffset, dist);
        }
    }

    // Animate cells over time
    noise += sin(time * 10.0) * 0.1;

    // Output color
    fragColor = vec4(noise, noise, noise, 1.0);
}