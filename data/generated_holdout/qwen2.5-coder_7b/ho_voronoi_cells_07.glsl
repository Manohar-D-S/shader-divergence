// Shadertoy entry point
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5; // Center the UV coordinates at the origin
    uv.x *= iResolution.x / iResolution.y; // Aspect ratio correction

    // Shift the UV coordinates based on time
    uv.x += sin(iTime) * 0.1;
    uv.y += cos(iTime) * 0.1;

    // Calculate Worley noise
    vec2 p = uv * 10.0;
    vec2 i = floor(p);
    vec2 f = fract(p);

    vec2 m = vec2(1e9);
    for (int j = -1; j <= 1; j++) {
        for (int k = -1; k <= 1; k++) {
            vec2 g = vec2(float(j), float(k));
            vec2 o = vec2(
                sqrt(dot(f - g, f - g)) + 0.1,
                dot(g, g)
            );
            m = min(m, o);
        }
    }

    // Color based on Worley noise
    vec3 col = vec3(m.x);
    col = mix(col, vec3(0.0), m.y);

    // Output the final color
    fragColor = vec4(col, 1.0);
}