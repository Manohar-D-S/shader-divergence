void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Get the aspect ratio of the screen
    float aspect = iResolution.x / iResolution.y;

    // Normalize the coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Scale the coordinates to fit the hex-grid pattern
    uv.x *= aspect * 2.0;
    uv.y *= 2.0;

    // Shift the grid to center it
    uv -= vec2(1.0, 1.0);

    // Rotate the grid
    uv = mat2(cos(iTime * 0.5), -sin(iTime * 0.5), sin(iTime * 0.5), cos(iTime * 0.5)) * uv;

    // Calculate the distance from the center
    float dist = length(uv);

    // Calculate the angle of the hexagon
    float angle = atan(uv.y, uv.x);

    // Calculate the hexagon's side length
    float sideLength = 0.25;

    // Calculate the hexagon's radius
    float radius = sideLength * sqrt(3.0);

    // Calculate the hexagon's center
    vec2 center = vec2(0.0, 0.0);

    // Calculate the hexagon's vertices
    vec2 vertex1 = center + vec2(radius * cos(angle), radius * sin(angle));
    vec2 vertex2 = center + vec2(radius * cos(angle + 2.0 * 3.14159 / 3.0), radius * sin(angle + 2.0 * 3.14159 / 3.0));
    vec2 vertex3 = center + vec2(radius * cos(angle + 4.0 * 3.14159 / 3.0), radius * sin(angle + 4.0 * 3.14159 / 3.0));
    vec2 vertex4 = center + vec2(radius * cos(angle + 6.0 * 3.14159 / 3.0), radius * sin(angle + 6.0 * 3.14159 / 3.0));
    vec2 vertex5 = center + vec2(radius * cos(angle + 8.0 * 3.14159 / 3.0), radius * sin(angle + 8.0 * 3.14159 / 3.0));
    vec2 vertex6 = center + vec2(radius * cos(angle + 10.0 * 3.14159 / 3.0), radius * sin(angle + 10.0 * 3.14159 / 3.0));

    // Calculate the hexagon's edges
    vec2 edge1 = vertex1 - vertex2;
    vec2 edge2 = vertex2 - vertex3;
    vec2 edge3 = vertex3 - vertex4;
    vec2 edge4 = vertex4 - vertex5;
    vec2 edge5 = vertex5 - vertex6;
    vec2 edge6 = vertex6 - vertex1;

    // Calculate the hexagon's normals
    vec2 normal1 = normalize(vec2(-edge1.y, edge1.x));
    vec2 normal2 = normalize(vec2(-edge2.y, edge2.x));
    vec2 normal3 = normalize(vec2(-edge3.y, edge3.x));
    vec2 normal4 = normalize(vec2(-edge4.y, edge4.x));
    vec2 normal5 = normalize(vec2(-edge5.y, edge5.x));
    vec2 normal6 = normalize(vec2(-edge6.y, edge6.x));

    // Calculate the hexagon's distances
    float dist1 = abs(dot(uv - vertex1, normal1));
    float dist2 = abs(dot(uv - vertex2, normal2));
    float dist3 = abs(dot(uv - vertex3, normal3));
    float dist4 = abs(dot(uv - vertex4, normal4));
    float dist5 = abs(dot(uv - vertex5, normal5));
    float dist6 = abs(dot(uv - vertex6, normal6));

    // Calculate the hexagon's minimum distance
    float minDist = min(min(min(min(min(dist1, dist2), dist3), dist4), dist5), dist6);

    // Calculate the hexagon's color
    vec3 color = vec3(0.0);
    if (minDist < sideLength)
    {
        color = vec3(1.0);
    }

    // Apply the color to the fragment
    fragColor = vec4(color, 1.0);
}