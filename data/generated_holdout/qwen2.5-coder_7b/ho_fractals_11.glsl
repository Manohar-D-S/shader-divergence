void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Input variables
    vec2 iResolution = iResolution.xy; // Resolution of the output image
    float iTime = iTime; // Time passed since the start of the animation

    // Normalize pixel coordinates to [-1, 1]
    vec2 uv = (fragCoord.xy / iResolution.xy) * 2.0 - 1.0;

    // Scale and rotate the coordinate system
    uv.x *= iResolution.x / iResolution.y; // Correct aspect ratio
    uv = rotate(uv, radians(45.0)); // Rotate by 45 degrees for symmetry

    // IFS parameters
    int numIterations = 8; // Number of iterations for the IFS
    float scale = 0.5; // Scaling factor for each iteration
    float angle = radians(360.0 / numIterations); // Angle between each iteration

    // IFS transformation matrix
    mat2 transform = mat2(
        cos(angle), -sin(angle),
        sin(angle), cos(angle)
    );

    // Apply IFS transformations
    vec2 point = uv;
    for (int i = 0; i < numIterations; i++) {
        point = scale * transform * point;
    }

    // Distance from the origin
    float dist = length(point);

    // Color based on distance
    vec3 color = vec3(0.0);
    if (dist < 0.1) {
        color = vec3(1.0, 0.0, 0.0); // Red for the center
    } else if (dist < 0.2) {
        color = vec3(0.0, 1.0, 0.0); // Green for the outer ring
    } else {
        color = vec3(0.0, 0.0, 1.0); // Blue for the background
    }

    // Output the final color
    fragColor = vec4(color, 1.0);
}

// Helper function to rotate a 2D vector by an angle
vec2 rotate(vec2 v, float angle) {
    mat2 rotationMatrix = mat2(
        cos(angle), -sin(angle),
        sin(angle), cos(angle)
    );
    return rotationMatrix * v;
}