void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalize pixel coordinates to [0, 1]
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based animation
    float t = iTime * 0.5;

    // Hexagon grid parameters
    float hexSize = 0.1;
    float hexHeight = hexSize * sqrt(3.0);
    float hexWidth = hexSize * 2.0;
    float hexSpacing = hexHeight * 0.75;

    // Calculate grid position
    vec2 gridPos = uv * hexSpacing;

    // Rotate grid
    gridPos = mat2(cos(t), -sin(t), sin(t), cos(t)) * gridPos;

    // Calculate hexagon center
    vec2 hexCenter = vec2(floor(gridPos.x / hexWidth) * hexWidth, floor(gridPos.y / hexHeight) * hexHeight);

    // Calculate hexagon corners
    vec2 hexCorners[6];
    for (int i = 0; i < 6; i++) {
        float angle = radians(60.0 * i);
        hexCorners[i] = hexCenter + vec2(cos(angle), sin(angle)) * hexSize;
    }

    // Calculate distance to hexagon center
    vec2 closestPoint;
    float minDist = 1.0;
    for (int i = 0; i < 6; i++) {
        vec2 dir = hexCorners[i] - gridPos;
        float dist = length(dir);
        if (dist < minDist) {
            minDist = dist;
            closestPoint = hexCorners[i];
        }
    }

    // Calculate distance to hexagon edges
    float edgeDist = 1.0;
    for (int i = 0; i < 6; i++) {
        vec2 dir = hexCorners[i] - gridPos;
        vec2 nextDir = hexCorners[(i + 1) % 6] - gridPos;
        vec2 perpDir = vec2(-nextDir.y, nextDir.x);
        float dist = abs(dot(dir, perpDir)) / length(perpDir);
        if (dist < edgeDist) {
            edgeDist = dist;
        }
    }

    // Calculate color based on distance
    vec3 color = vec3(0.0);
    if (minDist < hexSize) {
        color = vec3(1.0) - smoothstep(0.0, 0.1, minDist / hexSize);
    } else if (edgeDist < hexSize) {
        color = vec3(1.0) - smoothstep(0.0, 0.1, edgeDist / hexSize);
    }

    // Output final color
    fragColor = vec4(color, 1.0);
}