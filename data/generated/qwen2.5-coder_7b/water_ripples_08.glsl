void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize the coordinates to the range [-1, 1]
    vec2 uv = fragCoord.xy / iResolution.xy * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y; // Correct aspect ratio

    // Time-based parameters
    float time = iTime * 0.5; // Adjust the speed of the ripples

    // Calculate the distance from the center
    float dist = length(uv);

    // Calculate the ripple effect
    float ripple = sin(dist * 10.0 - time) * 0.5 + 0.5;

    // Apply the ripple effect to the color
    fragColor = vec4(vec3(ripple), 1.0);
}