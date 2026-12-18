void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;

    // Calculate the time-dependent frequency of the rolling clouds
    float t = iTime * 0.01;
    float freq = 10.0 + sin(t) * 5.0;

    // Calculate the cloud density at the current position
    float density = 0.0;
    for (int i = -5; i <= 5; i++) {
        float x = uv.x + (i * 0.1);
        float y = uv.y + (sin(t + i * 0.1) * 0.1);
        density += sin(x * freq + y * freq) * 0.1;
    }

    // Map the density to a color value
    density = clamp(density, 0.0, 1.0);
    vec3 col = vec3(density);

    // Add some noise to the color to create a more organic look
    col += sin((uv.x + t) * 10.0) * 0.1;
    col += sin((uv.y + t) * 10.0) * 0.1;

    // Output the final color
    fragColor = vec4(col, 1.0);
}