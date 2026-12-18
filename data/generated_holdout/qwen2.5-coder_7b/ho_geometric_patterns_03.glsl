void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Scale and center the coordinates
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y; // Correct aspect ratio

    // Time-based rotation
    float angle = iTime * 0.5;
    mat2 rot = mat2(cos(angle), -sin(angle), sin(angle), cos(angle));
    uv = rot * uv;

    // Distance from the center
    float dist = length(uv);

    // Polygon pattern
    float numSides = 6.0; // Number of sides for the polygon
    float angleStep = 2.0 * pi / numSides;
    float angleDist = mod(atan(uv.y, uv.x), angleStep);
    float polygonDist = abs(angleDist - pi / numSides);

    // Op-art effect
    float opacity = smoothstep(0.0, 0.05, polygonDist);
    vec3 color = vec3(1.0, 0.0, 0.0); // Red color

    // Final color
    fragColor = vec4(color, opacity);
}