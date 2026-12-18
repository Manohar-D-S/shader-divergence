// Shadertoy - Shifting Worley Noise Cells

// Worley noise function
float worley(vec2 p) {
    vec2 pi = floor(p);
    vec2 pf = fract(p);
    float r = 1.0;
    for (int y = -1; y <= 1; y++) {
        for (int x = -1; x <= 1; x++) {
            vec2 q = pi + vec2(x, y);
            vec2 d = q - p + vec2(x + 0.5, y + 0.5) * step(0.5, fract(q * 10.0));
            float d2 = dot(d, d);
            r = min(r, d2);
        }
    }
    return r;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    // Time-based shifting
    float shift = sin(iTime * 0.5) * 0.5 + 0.5;
    uv.x += shift;

    // Worley noise
    float noise = worley(uv * 10.0);

    // Color based on noise
    vec3 color = vec3(noise);
    color = mix(vec3(0.0), vec3(1.0), color);

    fragColor = vec4(color, 1.0);
}