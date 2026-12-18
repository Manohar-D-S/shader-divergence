void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based animation
    float time = iTime * 0.5;

    // Scale factor for the grid
    float scale = 10.0 + sin(time) * 5.0;

    // Calculate the grid position
    vec2 grid = uv * scale;

    // Calculate the nearest grid point
    vec2 nearest = floor(grid) + 0.5;

    // Calculate the distance to the nearest grid point
    vec2 offset = grid - nearest;
    float distance = length(offset);

    // Calculate the Voronoi cell color
    vec3 color = vec3(distance);

    // Smooth the edges of the cells
    color = smoothstep(0.0, 0.1, color);

    // Invert the color for a more contrasting effect
    color = 1.0 - color;

    // Set the fragment color
    fragColor = vec4(color, 1.0);
}