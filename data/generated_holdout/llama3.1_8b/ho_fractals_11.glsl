void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Set up some constants
    vec2 center = iResolution.xy / 2.0;
    vec2 uv = (fragCoord - center) / iResolution.y;
    float scale = 0.7;
    float angle = 0.5;
    float iterations = 10.0;

    // Start with a random point
    vec2 p = vec2(sin(iTime), cos(iTime));

    // Perform the IFS iterations
    for (float i = 0.0; i < iterations; i++) {
        // Apply the IFS rules
        vec2 newP = vec2(
            p.x * scale + uv.x * scale * cos(angle),
            p.y * scale + uv.x * scale * sin(angle)
        );

        // Check for symmetry
        if (newP.x < 0.0) {
            newP.x = -newP.x;
            newP.y = -newP.y;
        }

        // Update the point
        p = newP;
    }

    // Color the point
    vec3 color = vec3(
        sin(p.x * 10.0 + iTime),
        cos(p.y * 10.0 + iTime),
        sin(p.x * 10.0 + iTime) * cos(p.y * 10.0 + iTime)
    );

    // Output the color
    fragColor = vec4(color, 1.0);
}