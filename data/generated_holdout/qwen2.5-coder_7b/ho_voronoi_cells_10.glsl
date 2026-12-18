void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Get the normalized coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Convert to [-1, 1] range

    // Time-based seed for randomness
    float seed = iTime * 0.01;

    // Generate random points for Voronoi
    vec2 p = uv * 10.0 + seed;
    vec2 q = floor(p);
    vec2 r = p - q;

    // Calculate the distance to the nearest point
    float minDist = 1.0;
    for (int x = -1; x <= 1; x++) {
        for (int y = -1; y <= 1; y++) {
            vec2 offset = vec2(float(x), float(y));
            vec2 point = q + offset + fract(sin(dot(offset, vec2(12.9898, 78.233))) * 43758.5453);
            vec2 diff = point - p;
            float dist = length(diff);
            minDist = min(minDist, dist);
        }
    }

    // Calculate the Voronoi color
    vec3 color = vec3(0.0);
    if (minDist < 0.01) {
        color = vec3(1.0, 0.0, 0.0); // Red for close points
    } else {
        color = vec3(0.0, 0.0, 1.0); // Blue for distant points
    }

    // Apply a crystalline effect
    float crystal = smoothstep(0.0, 0.01, minDist);
    color = mix(color, vec3(0.5), crystal);

    // Output the final color
    fragColor = vec4(color, 1.0);
}