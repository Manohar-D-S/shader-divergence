void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based seed for randomness
    float seed = iTime * 10.0;

    // Scale and offset for the grid
    float scale = 10.0;
    vec2 offset = vec2(sin(seed), cos(seed)) * 0.5;

    // Generate random points in the grid
    vec2 grid = floor(uv * scale + offset);
    vec2 gridOffset = fract(uv * scale + offset);

    // Calculate the distance to the nearest point in the grid
    vec2 nearestPoint = grid + gridOffset;
    vec2 nearestDist = distance(nearestPoint, uv);

    // Calculate the distance to the next nearest point in the grid
    vec2 nextPoint = grid + gridOffset + vec2(1.0, 0.0);
    vec2 nextDist = distance(nextPoint, uv);

    nextPoint = grid + gridOffset + vec2(0.0, 1.0);
    nextDist = min(nextDist, distance(nextPoint, uv));

    nextPoint = grid + gridOffset + vec2(1.0, 1.0);
    nextDist = min(nextDist, distance(nextPoint, uv));

    // Calculate the distance to the previous nearest point in the grid
    nextPoint = grid + gridOffset - vec2(1.0, 0.0);
    nextDist = min(nextDist, distance(nextPoint, uv));

    nextPoint = grid + gridOffset - vec2(0.0, 1.0);
    nextDist = min(nextDist, distance(nextPoint, uv));

    nextPoint = grid + gridOffset - vec2(1.0, 1.0);
    nextDist = min(nextDist, distance(nextPoint, uv));

    // Calculate the distance to the diagonal nearest point in the grid
    nextPoint = grid + gridOffset + vec2(1.0, -1.0);
    nextDist = min(nextDist, distance(nextPoint, uv));

    nextPoint = grid + gridOffset + vec2(-1.0, 1.0);
    nextDist = min(nextDist, distance(nextPoint, uv));

    // Calculate the distance to the diagonal previous nearest point in the grid
    nextPoint = grid + gridOffset - vec2(1.0, -1.0);
    nextDist = min(nextDist, distance(nextPoint, uv));

    nextPoint = grid + gridOffset - vec2(-1.0, 1.0);
    nextDist = min(nextDist, distance(nextPoint, uv));

    // Calculate the Voronoi color
    vec3 color = vec3(0.0);
    if (nearestDist < nextDist) {
        color = vec3(1.0, 0.0, 0.0); // Red for nearest point
    } else {
        color = vec3(0.0, 1.0, 0.0); // Green for next nearest point
    }

    // Smooth the edges
    float edge = smoothstep(0.0, 0.01, nearestDist - nextDist);
    color = mix(color, vec3(0.5, 0.5, 0.5), edge);

    // Output the final color
    fragColor = vec4(color, 1.0);
}