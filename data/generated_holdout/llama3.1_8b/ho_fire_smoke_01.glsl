void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);

    // Calculate the height of the smoke plume
    float h = sin(iTime + uv.x * 10.0) * 0.2;

    // Calculate the color of the smoke
    col = vec3(0.5, 0.5, 0.5) + sin(iTime + uv.y * 10.0) * 0.2;

    // Add some noise to the color
    col += sin(iTime + uv.x * 10.0 + uv.y * 10.0) * 0.1;

    // Calculate the final color based on the height of the smoke
    if (h < uv.y) {
        col = vec3(0.0);
    } else if (h < uv.y + 0.1) {
        col = vec3(0.5, 0.5, 0.5);
    } else if (h < uv.y + 0.2) {
        col = vec3(1.0, 1.0, 1.0);
    } else {
        col = vec3(0.0);
    }

    // Output the final color
    fragColor = vec4(col, 1.0);
}