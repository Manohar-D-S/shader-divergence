void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Scale to -1 to 1

    // Time-based rotation
    float angle = iTime * 0.5;

    // Distance from the center
    float dist = length(uv);

    // Number of sides for the polygon
    float sides = 6.0 + sin(iTime * 0.5) * 2.0; // Varying number of sides

    // Calculate the angle of the polygon
    float polygonAngle = atan(uv.y, uv.x) + angle;
    float segmentAngle = 2.0 * 3.141592653589793 / sides;

    // Determine if the pixel is inside the polygon
    float inside = mod(floor(polygonAngle / segmentAngle), 2.0);

    // Color based on whether the pixel is inside or outside the polygon
    vec3 color = inside == 1.0 ? vec3(1.0, 0.0, 0.0) : vec3(0.0, 0.0, 1.0);

    // Fade out the edges
    float edgeFade = smoothstep(0.95, 1.0, dist);
    color *= edgeFade;

    // Output the final color
    fragColor = vec4(color, 1.0);
}