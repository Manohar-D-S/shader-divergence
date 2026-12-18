void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Get the aspect ratio of the screen
    float aspect = iResolution.x / iResolution.y;

    // Normalize the coordinates to the range [-1, 1]
    vec2 uv = fragCoord / iResolution.xy * 2.0 - 1.0;
    uv.x *= aspect; // Adjust for aspect ratio

    // Calculate the distance from the center
    float dist = length(uv);

    // Calculate the angle around the center
    float angle = atan(uv.y, uv.x);

    // Number of sides for the polygon
    int sides = 12;

    // Calculate the angle step for the polygon
    float angleStep = 2.0 * PI / sides;

    // Calculate the closest angle to the current angle
    float closestAngle = round(angle / angleStep) * angleStep;

    // Calculate the distance to the closest angle
    float closestDist = abs(angle - closestAngle);

    // Calculate the thickness of the polygon
    float thickness = 0.05;

    // Calculate the color based on the distance to the closest angle
    float color = smoothstep(thickness, thickness * 1.5, closestDist);

    // Set the fragment color
    fragColor = vec4(vec3(color), 1.0);
}