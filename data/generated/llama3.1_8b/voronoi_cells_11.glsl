// Main shader
void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset for animation
    float time = iTime * 0.1;

    // Calculate Worley noise coordinates
    vec2 cellPos = floor(uv * 10.0);
    vec2 cellUV = fract(uv * 10.0);
    vec2 noisePos = cellPos + cellUV * 0.1;

    // Calculate distance to nearest cell
    float dist = length(
        fract(noisePos) - fract(cellPos)
    );

    // Animate the pattern
    dist += sin(time + cellPos.x * 10.0 + cellPos.y * 20.0) * 0.1;

    // Output the color
    vec3 col = vec3(dist);
    fragColor = vec4(col, 1.0);
}