void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Seed points for Voronoi cells
    vec2 seed[10];
    seed[0] = vec2(0.1, 0.1);
    seed[1] = vec2(0.3, 0.3);
    seed[2] = vec2(0.5, 0.5);
    seed[3] = vec2(0.7, 0.7);
    seed[4] = vec2(0.9, 0.9);
    seed[5] = vec2(0.2, 0.8);
    seed[6] = vec2(0.8, 0.2);
    seed[7] = vec2(0.4, 0.6);
    seed[8] = vec2(0.6, 0.4);
    seed[9] = vec2(0.1, 0.9);

    // Calculate distance to seed points
    float dist = 1.0;
    for (int i = 0; i < 10; i++) {
        dist = min(dist, length(uv - seed[i]));
    }

    // Color based on distance to seed points
    vec3 col = vec3(0.0);
    for (int i = 0; i < 10; i++) {
        col += vec3(1.0 - dist * 0.1, 0.0, 0.0) * pow(0.5, length(uv - seed[i]));
    }

    // Add some noise to the color
    col += 0.1 * sin(iTime * 10.0 + uv.x * 100.0 + uv.y * 100.0);

    // Output the final color
    fragColor = vec4(col, 1.0);
}