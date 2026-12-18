void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Set up some constants
    const int numPoints = 20;
    const float pointSpacing = 0.1;
    const float cellSize = 1.0;

    // Calculate the center of the screen
    vec2 center = iResolution.xy / 2.0;

    // Calculate the point positions
    vec2 points[numPoints];
    for (int i = 0; i < numPoints; i++) {
        points[i] = center + vec2(
            sin(iTime + i * 0.1) * pointSpacing,
            cos(iTime + i * 0.1) * pointSpacing
        );
    }

    // Calculate the distance to the nearest point
    float dist = 1.0;
    for (int i = 0; i < numPoints; i++) {
        float d = distance(fragCoord, points[i]);
        if (d < dist) {
            dist = d;
        }
    }

    // Calculate the cell color
    vec3 cellColor = vec3(
        sin(dist * 10.0 + iTime),
        cos(dist * 10.0 + iTime),
        sin(dist * 10.0 + iTime)
    );

    // Output the cell color
    fragColor = vec4(cellColor, 1.0);
}