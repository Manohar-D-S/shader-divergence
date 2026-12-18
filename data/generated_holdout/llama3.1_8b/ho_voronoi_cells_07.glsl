void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Cell size and shift
    float cellSize = 0.1;
    vec2 cellShift = vec2(sin(t), cos(t)) * cellSize;

    // Worley noise
    float noise = 0.0;
    for (int i = -1; i <= 1; i++) {
        for (int j = -1; j <= 1; j++) {
            vec2 cellUV = floor(uv + vec2(i, j) + cellShift);
            float dist = length(mod(cellUV, 1.0) - 0.5);
            noise += dist * 0.1;
        }
    }

    // Output
    fragColor = vec4(vec3(noise), 1.0);
}