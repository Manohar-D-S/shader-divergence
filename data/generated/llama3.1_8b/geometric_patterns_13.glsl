void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Hexagonal grid parameters
    float hexSize = 0.1;
    float hexSpacing = 0.2;

    // Calculate hexagon position and rotation
    float t = iTime;
    float r = sin(t * 0.1) * 0.5 + 0.5;
    float theta = sin(t * 0.2) * 3.14159 * 2;
    vec2 hexPos = vec2(r * cos(theta), r * sin(theta));

    // Calculate hexagon vertices
    vec2 hexVertices[6];
    hexVertices[0] = hexPos + vec2(-hexSize, 0);
    hexVertices[1] = hexPos + vec2(hexSize, 0);
    hexVertices[2] = hexPos + vec2(hexSize * 0.5, hexSize * 0.866025);
    hexVertices[3] = hexPos + vec2(-hexSize * 0.5, hexSize * 0.866025);
    hexVertices[4] = hexPos + vec2(-hexSize, 0);
    hexVertices[5] = hexPos + vec2(hexSize * 0.5, -hexSize * 0.866025);

    // Calculate distance to nearest hexagon vertex
    float minDist = 1.0;
    for (int i = 0; i < 6; i++) {
        float dist = distance(uv, hexVertices[i]);
        if (dist < minDist) {
            minDist = dist;
        }
    }

    // Color based on distance to nearest hexagon vertex
    vec3 col = vec3(0.0);
    if (minDist < hexSpacing) {
        col = vec3(1.0, 0.0, 0.0); // Red
    } else {
        col = vec3(0.0, 0.0, 1.0); // Blue
    }

    // Output color
    fragColor = vec4(col, 1.0);
}