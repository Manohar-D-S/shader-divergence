void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;

    // Convert to polar coordinates
    float r = length(uv);
    float theta = atan(uv.y, uv.x);

    // Introduce twisting effect by adding iTime to theta
    theta += sin(iTime * 0.1) * 0.1;

    // Map theta to a range of 0 to 1
    theta = fract(theta);

    // Create a tunnel effect by using a sine function
    float tunnel = sin(theta * 10.0) * 0.5 + 0.5;

    // Map the tunnel effect to the color
    vec3 col = vec3(tunnel, tunnel, tunnel);

    // Add some noise to the color to create a more interesting effect
    col += sin((theta + iTime * 0.01) * 10.0) * 0.1;

    // Output the final color
    fragColor = vec4(col, 1.0);
}