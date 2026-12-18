uniform vec2 iResolution;
uniform float iTime;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;

    // Calculate the Voronoi cell size
    float cellSize = 10.0 + sin(iTime * 0.1) * 2.0;

    // Calculate the Voronoi cell position
    vec2 cellPos = floor(uv * cellSize) / cellSize;

    // Calculate the distance to the nearest cell boundary
    float dist = length(uv - cellPos);

    // Calculate the color based on the distance to the nearest cell boundary
    vec3 color = vec3(
        sin((dist * 10.0 + iTime * 0.1) * 3.14),
        sin((dist * 10.0 + iTime * 0.1 + 1.0) * 3.14),
        sin((dist * 10.0 + iTime * 0.1 + 2.0) * 3.14)
    );

    // Output the color
    fragColor = vec4(color, 1.0);
}