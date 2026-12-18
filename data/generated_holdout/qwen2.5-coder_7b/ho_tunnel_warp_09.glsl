void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Get the aspect ratio of the screen
    float aspect = iResolution.x / iResolution.y;

    // Normalize the screen coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Distort the UV coordinates based on a sine wave pattern
    uv.x = uv.x * aspect + sin(uv.y * 10.0 + iTime) * 0.05;
    uv.y = uv.y + sin(uv.x * 10.0 + iTime) * 0.05;

    // Map the distorted UV coordinates to the range [0, 1]
    uv.x = fract(uv.x);
    uv.y = fract(uv.y);

    // Create a gradient effect
    vec3 color = mix(vec3(0.0, 0.0, 0.0), vec3(1.0, 1.0, 1.0), uv.y);

    // Set the output color
    fragColor = vec4(color, 1.0);
}