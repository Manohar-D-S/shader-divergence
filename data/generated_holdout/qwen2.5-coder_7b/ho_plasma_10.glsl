void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize pixel coordinates to [0, 1]
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Scale and rotate the coordinates
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;
    uv = rotate(uv, iTime * 0.5);

    // Calculate the distance from the center
    float dist = length(uv);

    // Calculate the angle
    float angle = atan(uv.y, uv.x);

    // Create a spiral effect
    float spiral = dist * angle * 10.0;

    // Create a plasma effect
    float plasma = sin(spiral + iTime * 10.0) * 0.5 + 0.5;

    // Create a rainbow effect
    vec3 rainbow = vec3(
        sin(plasma * 2.0 + 0.0),
        sin(plasma * 2.0 + 2.0),
        sin(plasma * 2.0 + 4.0)
    );

    // Set the fragment color
    fragColor = vec4(rainbow, 1.0);
}

// Helper function to rotate a 2D vector
vec2 rotate(vec2 v, float a) {
    mat2 m = mat2(cos(a), -sin(a), sin(a), cos(a));
    return m * v;
}