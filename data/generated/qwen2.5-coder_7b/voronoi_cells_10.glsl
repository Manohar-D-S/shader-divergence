out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

// Function to calculate the distance to the nearest point in a grid
float voronoi(vec2 p) {
    vec2 grid = floor(p);
    vec2 gridOffset = grid + vec2(0.5);
    vec2 gridDist = abs(p - gridOffset);
    vec2 gridDistMin = gridDist;
    vec2 gridDistMinOffset = gridOffset;
    
    // Check the 8 neighboring cells
    for (int x = -1; x <= 1; x++) {
        for (int y = -1; y <= 1; y++) {
            vec2 neighbor = grid + vec2(x, y);
            vec2 neighborOffset = neighbor + vec2(0.5);
            vec2 neighborDist = abs(p - neighborOffset);
            if (neighborDist.x < gridDistMin.x || (neighborDist.x == gridDistMin.x && neighborDist.y < gridDistMin.y)) {
                gridDistMin = neighborDist;
                gridDistMinOffset = neighborOffset;
            }
        }
    }
    
    // Calculate the Voronoi distance
    float voronoiDist = length(gridDistMin);
    return voronoiDist;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;
    
    float time = iTime * 0.5;
    float scale = 10.0 + sin(time) * 5.0;
    
    vec2 p = uv * scale;
    float v = voronoi(p);
    
    // Color based on the Voronoi distance
    vec3 color = vec3(0.0);
    if (v < 0.01) {
        color = vec3(1.0, 0.5, 0.0); // Crystal-like color
    } else if (v < 0.02) {
        color = vec3(0.5, 1.0, 0.5); // Crystal-like color
    } else if (v < 0.03) {
        color = vec3(0.5, 0.5, 1.0); // Crystal-like color
    } else {
        color = vec3(0.1, 0.1, 0.1); // Background color
    }
    
    fragColor = vec4(color, 1.0);
}