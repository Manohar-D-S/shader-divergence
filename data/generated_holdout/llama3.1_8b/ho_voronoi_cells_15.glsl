void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset for shifting the noise
    float t = iTime * 0.1;

    // Worley noise parameters
    vec2 cellSize = vec2(1.0, 1.0);
    vec2 cellOffset = vec2(sin(t), cos(t)) * 0.5;

    // Calculate the cell coordinates
    vec2 cellUV = floor(uv * cellSize) + cellOffset;

    // Calculate the distance to the nearest point
    float dist = 1.0;
    for (int i = 0; i < 4; i++) {
        vec2 p = cellUV + vec2(i & 1, i >> 1);
        dist = min(dist, length(p - uv));
    }

    // Output the distance as the final color
    fragColor = vec4(dist, dist, dist, 1.0);
}