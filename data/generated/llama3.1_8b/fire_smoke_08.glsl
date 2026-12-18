void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);

    // Calculate the flicker pattern
    float flicker = sin(iTime * 10.0) * 0.5 + 0.5;

    // Create the campfire colors
    vec3 fireColor = vec3(1.0, 0.5, 0.2);
    vec3 emberColor = vec3(1.0, 0.2, 0.0);

    // Create the flickering fire effect
    col = mix(fireColor, emberColor, flicker);

    // Add some noise to the fire
    col += 0.1 * sin((uv.x + iTime * 2.0) * 10.0) * vec3(0.1, 0.1, 0.1);

    // Add some ambient light
    col += 0.2 * vec3(0.5, 0.5, 0.5);

    // Output the final color
    fragColor = vec4(col, 1.0);
}