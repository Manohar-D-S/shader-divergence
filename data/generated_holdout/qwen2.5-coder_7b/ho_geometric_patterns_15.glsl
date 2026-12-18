void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based rotation
    float angle = iTime * 0.5;

    // Rotate UVs
    uv -= 0.5;
    uv.x = uv.x * cos(angle) - uv.y * sin(angle);
    uv.y = uv.x * sin(angle) + uv.y * cos(angle);
    uv += 0.5;

    // Distance from the center
    float dist = length(uv);

    // Number of polygons
    int numPolygons = 12;

    // Angle of each polygon
    float polygonAngle = 2.0 * PI / float(numPolygons);

    // Find the closest polygon
    float closestAngle = floor(atan2(uv.y, uv.x) / polygonAngle) * polygonAngle;
    float closestDist = length(vec2(cos(closestAngle), sin(closestAngle)) - uv);

    // Op-art effect
    float opacity = smoothstep(0.0, 0.01, closestDist);
    vec3 color = vec3(1.0, 0.0, 0.0) * opacity;

    // Fade out at the edges
    opacity *= smoothstep(0.95, 1.0, dist);
    color *= opacity;

    // Output the final color
    fragColor = vec4(color, 1.0);
}