void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Center the origin at the center of the screen

    // Time-based rotation
    float angle = iTime * 0.5;
    mat2 rotation = mat2(cos(angle), -sin(angle), sin(angle), cos(angle));
    uv = rotation * uv;

    // Distance from the center
    float dist = length(uv);

    // Concentric polygon pattern
    float numSides = 6.0; // Number of sides for the polygon
    float angleStep = 1.0 / numSides;
    float angleOffset = fract(dist * numSides) * angleStep;
    float angleDist = abs(fract(uv.x / angleStep + angleOffset) - 0.5) * 2.0;

    // Color based on distance and angle
    vec3 color = vec3(0.0);
    if (angleDist < 0.1) {
        color = vec3(1.0, 0.0, 0.0); // Red for the polygon
    } else {
        color = vec3(0.0, 0.0, 1.0); // Blue for the background
    }

    // Slightly vary the color based on distance
    color *= smoothstep(0.0, 0.1, dist);

    // Output the final color
    fragColor = vec4(color, 1.0);
}