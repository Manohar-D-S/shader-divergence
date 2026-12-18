void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalize the coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Center the origin at the center of the screen

    // Time-based parameters
    float t = iTime * 0.5; // Adjust the speed of the pattern

    // Spiral effect
    float angle = atan(uv.y, uv.x);
    float radius = length(uv);
    float spiral = angle + radius * 10.0; // Adjust the tightness of the spiral

    // Rainbow colors
    float r = sin(spiral + t);
    float g = sin(spiral + t + 2.0944); // 2.0944 radians = 120 degrees
    float b = sin(spiral + t + 4.1888); // 4.1888 radians = 240 degrees

    // Clamp the colors to the range [0, 1]
    r = clamp(r, 0.0, 1.0);
    g = clamp(g, 0.0, 1.0);
    b = clamp(b, 0.0, 1.0);

    // Set the final color
    fragColor = vec4(r, g, b, 1.0);
}