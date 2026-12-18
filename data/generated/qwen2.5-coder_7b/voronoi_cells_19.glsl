// GLSL code for moving Worley noise cells

// Worley noise function
float worley(vec2 p) {
    vec2 pi = floor(p);
    vec2 pf = fract(p);
    float minDist = 1.0;
    for (int y = -1; y <= 1; y++) {
        for (int x = -1; x <= 1; x++) {
            vec2 offset = vec2(x, y);
            vec2 q = pi + offset;
            vec2 r = q + vec2(rand(q), rand(q + vec2(1.0, 0.0)));
            vec2 d = r - p;
            minDist = min(minDist, length(d));
        }
    }
    return minDist;
}

// Random function
float rand(vec2 co) {
    return fract(sin(dot(co.xy, vec2(12.9898, 78.233))) * 43758.5453);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    // Time-based offset
    float timeOffset = iTime * 0.5;

    // Moving Worley noise
    float noise = worley(uv + timeOffset);

    // Color based on noise
    vec3 color = vec3(noise);

    // Smooth the color transition
    color = smoothstep(0.0, 1.0, color);

    // Output the final color
    fragColor = vec4(color, 1.0);
}