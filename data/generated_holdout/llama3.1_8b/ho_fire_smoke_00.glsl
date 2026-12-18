void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);

    // Calculate the flame's position and size
    float flameX = sin(iTime * 0.1) * 0.5 + 0.5;
    float flameY = sin(iTime * 0.2) * 0.5 + 0.5;
    float flameSize = sin(iTime * 0.3) * 0.2 + 0.1;

    // Calculate the distance from the flame's center
    float dist = length(uv - vec2(flameX, flameY));

    // Calculate the color based on the distance and flame size
    if (dist < flameSize) {
        col = vec3(1.0, 0.5, 0.0); // Orange color for the flame
    } else if (dist < flameSize * 2.0) {
        col = mix(vec3(1.0, 0.5, 0.0), vec3(0.5, 0.2, 0.0), (dist - flameSize) / (flameSize * 2.0));
    } else {
        col = vec3(0.5, 0.2, 0.0); // Darker color for the background
    }

    // Add some noise to the color to make it flicker
    col += sin(iTime * 0.5 + uv.x * 10.0 + uv.y * 20.0) * 0.1;

    // Output the final color
    fragColor = vec4(col, 1.0);
}